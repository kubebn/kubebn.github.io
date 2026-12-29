---
title: "Kubernetes As a Service (KAAS) in Proxmox using Talos"
date: 2025-03-14T07:38:10Z
description: "Provisioning Kubernetes clusters on Proxmox with Talos, Sidero and FluxCD."
tags: ["proxmox", "kubernetes", "fluxcd", "terraform"]
---

The Talos-Proxmox-KaaS repository demonstrates how to use Talos Linux, Sidero (CAPI), FluxCD, and Proxmox Operator to provision Kubernetes clusters in a GitOps-driven environment. This setup integrates various tools such as Talos, Proxmox, Cilium, and FluxCD for seamless cluster management and deployment.

Key Features:

- Proxmox & Talos Integration: Using Terraform to provision and manage clusters.
- GitOps: Automates Kubernetes application management with FluxCD.
- Infrastructure Automation: Automates provisioning and deployment using tools like Packer, Terraform.

https://github.com/kubebn/talos-proxmox-kaas
