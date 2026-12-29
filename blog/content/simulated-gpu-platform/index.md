---
title: "Breaking GPUs I don't have"
date: 2026-12-29T12:06:38Z
description: "A Kubernetes GPU platform on kind with simulated GPUs, and what I learned by injecting faults into it."
tags: ["kubernetes", "gpu", "nvidia", "monitoring"]
---

What does a Kubernetes platform do when a GPU overheats, or drops off the bus in the middle of a job? I wanted a GPU simulation where I could investigate common problems of GPU platforms and the undercloud below them. So I built a lab where the GPUs are fake and the software around them is real:

https://github.com/kubebn/simulated-gpu-platform

It runs on my Mac mini (M2 Pro, 16 GB). One command builds the cluster, another one breaks a GPU and checks that the node is taken out of service, the workload moves and the node comes back after the repair.

Later I want to turn it into a proper platform with an undercloud and an overcloud. The simulation could then run in CI and test changes to that platform without any GPU nodes.

## What is in it

[NVIDIA Mokka](https://github.com/NVIDIA/k8s-test-infra) provides the fake part. It replaces the NVIDIA driver library with a mock, so `nvidia-smi` lists eight H100s on every kind worker. The rest is what you would install on real nodes:

- kind with Kubernetes 1.37 and Cilium without kube-proxy, one control plane and three workers
- NVIDIA GPU Operator with the DRA driver, DCGM and the DCGM exporter
- NVSentinel, which finds faulty GPUs, cordons and drains the node, and brings it back
- VictoriaMetrics, VictoriaLogs and Grafana

You need Docker Desktop with about 12 GB of memory, and [mise](https://mise.jdx.dev), which installs the other tools.

```bash
git clone https://github.com/kubebn/simulated-gpu-platform
cd simulated-gpu-platform
mise trust && mise install
mise run up hgx
mise run exp 01
```

The first build downloads about 5 GB of images into a local cache. After that it takes about five minutes.

Experiment 01 sets one GPU to 142 °C and waits:

```
target     hgx-worker3 gpu 0
detected   41.9s      the fault is seen
cordoned   41.9s      the node takes no new work
moved      43.0s      the workload runs on another node
recovered  17.5s      after cooling, the node is back
PASS
```

![Grafana dashboard with simulated data: three nodes with 8 GPUs each, and GPU 0 on hgx-worker at 92 °C while the others stay at 34 °C](gpu-dashboard.png)

There are 11 experiments. They cover uncorrectable ECC errors, Xids, NVLink errors, three nodes failing together and NVSentinel itself going down. One of them breaks nothing for 15 minutes and expects silence. The full run takes about an hour and peaks at 7.3 GiB of memory.

## GPUs without the device plugin

The main lab has no device plugin. GPUs are allocated through DRA, but a pod can still ask for `nvidia.com/gpu: 1` as usual. The DeviceClass that comes with the operator doesn't set `extendedResourceName`, so at first those pods stayed Pending. This one fixed it:

```yaml
apiVersion: resource.k8s.io/v1
kind: DeviceClass
metadata: {name: gpu-extended-resource}
spec:
  extendedResourceName: nvidia.com/gpu
  selectors:
    - cel: {expression: "device.driver == 'gpu.nvidia.com' && device.attributes['gpu.nvidia.com'].type == 'gpu'"}
```

Before you copy this to production: NVIDIA says GPU allocation through its DRA driver is not officially supported yet, and the `GPUCluster` mode of the operator that I use is marked experimental.

## A lost GPU can go unnoticed

When a GPU disappeared without an Xid in the kernel log, NVSentinel did nothing in the 150 seconds I waited. The GPU's metrics simply stopped, so an alert on temperature or errors had nothing to fire on either.

What works is counting GPUs per node and comparing with the most that node has reported in the last day:

```yaml
- alert: GpuMissing
  expr: >-
    count by (hostname) (max by (hostname, gpu) (DCGM_FI_DEV_GPU_TEMP_CELSIUS))
    < max_over_time(count by (hostname) (max by (hostname, gpu) (DCGM_FI_DEV_GPU_TEMP_CELSIUS))[1d:5m])
  for: 30s
```

It has no hardcoded 8, so it doesn't care how many GPUs a node has. If a node stops reporting altogether, this alert stays silent, so there is a second one for that.

NVSentinel didn't act on NVLink errors either. Those get an alert, and a person decides.

## The health system can take out healthy nodes

I restarted DCGM once and NVSentinel cordoned two healthy nodes, because it had lost its connection to DCGM. It now waits for eight failed cycles before it reports that.

NVSentinel also has a circuit breaker that stops it from cordoning too much. On three GPU nodes with the default settings, a second faulty node within five minutes trips it, even when the first one has already recovered. While it is tripped, recovery is blocked too. If you reset it before you uncordon the healthy nodes, it trips again. I'd rather find that order in a lab than during an incident.

## Ready does not mean connected

A second, smaller lab simulates GB300 nodes with NVLink domains. There, a `ComputeDomain` reported Ready while one of my network policies was blocking its two IMEX daemons from talking to each other. Each daemon could reach only itself.

The check now asks the daemons with `nvidia-imex-ctl` instead of trusting the status.

## One lost GPU, zero GPUs left

A third lab uses the classic device plugin (v0.18.2) for MIG slices. I made one of the two GPUs on the node disappear, and the plugin marked both as unhealthy. `nvidia.com/gpu` on that node went from 14 slices to 0. Bringing the GPU back changed nothing until I restarted the plugin.

## The bug that was mine

All kind nodes share one kernel, and so one kernel log, which outlives the clusters. A new cluster read the Xids of experiments from hours earlier, and NVSentinel cordoned and drained a perfectly healthy worker right after the build. The drain also evicted the pod my network test was using, so what I saw first was a failing network test.

Now the build clears the old log entries on the nodes before it installs NVSentinel.

## What it can't tell you

No GPU work happens here, so the lab says nothing about CUDA, NCCL, RDMA or performance. The faults are clean, and real hardware fails in messier ways. The timings are from my Mac mini. Some of what I saw could also come from the mock, and I'd check the device plugin behaviour on a real node before relying on it.

It is a good place to try alerts, runbooks and upgrades before they get near a real GPU. The repo has a runbook for each of the 12 alerts, and the notes from all the tests, including the ones that failed.
