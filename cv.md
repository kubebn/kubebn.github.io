# Boriss Novickovs

Senior AI Platform Engineer, GPU and Kubernetes infrastructure

Dubai, UAE · [bnovickovs@gmail.com](mailto:bnovickovs@gmail.com) · [github.com/kubebn](https://github.com/kubebn) · [linkedin.com/in/bnovickovs](https://www.linkedin.com/in/bnovickovs/) · [kubebn.github.io/blog](https://kubebn.github.io/blog/)

British and Latvian citizen · UAE Golden Visa

## Summary

I build multi-tenant Kubernetes platforms that other teams use as a service, these days mostly for GPU workloads. 10 years in infrastructure. At Emirates I designed the GPU platform used for AI training and LLM inference, and the AKS Blueprint that 70+ teams now run on. Before that I worked on AKS/EKS for a SaaS company, GKE and Anthos/Istio for financial services clients, and OpenShift at Experian. I started as a sysadmin in data centre hosting. Still fully hands-on.

## Professional experience

### Sr. Technical DevOps Engineer | Container Management

Emirates | Sept 2024 – Present | Dubai

- Designed the GPU Kubernetes as a Service (KaaS) platform: 100+ H100/H200 nodes across bare metal and multi-cloud. 20+ teams use it daily for distributed training and LLM inference (vLLM, SGLang, AIBRIX).
- Created the AKS Blueprint, the main standard at Emirates for onboarding to AKS. 70+ teams use it now. It has the company's guardrails, practices, security requirements and automation built in.
- Built multi-tenant Containers as a Service (CaaS) and KaaS on EKS/AKS with vCluster and FluxCD. Before that, teams brought their own clusters with Terraform. Now 20+ teams get a virtual cluster in under 3 minutes instead of sharing namespaces.
- Saved $410K a year: $180K by tuning Karpenter, HPA and VPA for GitLab runners and Argo Workflows, and $230K by moving OpenShift clusters from cloud to on-prem.
- Set up observability with Prometheus, Mimir, Grafana and Dynatrace, including GPU and Istio/Envoy metrics. Production downtime went down by roughly 15–25%.
- Introduced progressive delivery with Istio, using canary and blue-green releases. Rollback incidents went down by 50%.
- Package and maintain the Wiz, Dynatrace, Splunk and Illumio Helm charts that ship with the EKS/AKS blueprints, so nobody has to install them on each cluster by hand.

### Senior DevOps Engineer

Intapp | Aug 2023 – Aug 2024 | London

- Multi-tenant CaaS platform on AKS/EKS with FluxCD, Kyverno and Workload Identity. Teams could run heavy SaaS analytics workloads in isolated environments without direct cluster access.
- Wrote a Python tool that collects cost data from 30+ Kubecost deployments. Together with the FinOps team we used it, along with Robusta, to find and remove idle workloads.
- Automated Azure provisioning in Terraform (VNets, NSGs, load balancers, DNS). Deployments took half the time and configuration drift stopped.

### Senior Kubernetes Cloud Engineer

GFT | Oct 2021 – Aug 2023 | London

- Rolled out Anthos Service Mesh (Istio) on GKE clusters for financial services clients, covering mTLS, traffic policies and observability. The team then used my setup as the reference for new clients.
- Wrote a GKE design template for service mesh, security and workload scheduling, which became the company standard for all client deployments.
- Built Terraform multi-cluster tooling that cut cluster provisioning from days to hours. Ran Kubernetes and service mesh workshops for 15+ engineers.
- Introduced progressive delivery with Argo Rollouts and Anthos Service Mesh: canary and dark releases, with zero-downtime deploys.

### OpenShift/Kubernetes DevOps Engineer

Experian | Oct 2020 – Oct 2021 | Nottingham

- Worked on a global hybrid OpenShift platform with 100+ nodes across on-prem and AWS, including cross-region networking and secure data paths for ML workloads.
- Migrated from OpenShift SDN to Cilium for eBPF observability and tighter network policies. Automated provisioning with Terraform and ArgoCD.

### Earlier career

Trakm8, TCS | Jul 2017 – Oct 2020 | UK

Service Delivery Engineer at Trakm8 (Dec 2019 – Oct 2020); System Administrator at TCS (Jul 2017 – Nov 2019). Data centre operations, server administration (IBM, HPE, Dell EMC), and virtualisation (VMware, Hyper-V).

## Projects

- **GPU KaaS platform (Emirates):** How the platform above works. H100, H200 and A-series nodes come from several hardware vendors, and training and inference run side by side on shared clusters. Workers are Talos Linux VMs on QEMU that join master nodes in AWS (Terraform and HashiCorp Nomad), so tenants get full GPU access without a dedicated bare-metal server. Sites are connected with a WireGuard mesh (KubeSpan and Kilo). Only master-worker traffic between sites goes through the encrypted tunnels; local pod-to-pod traffic stays on native interfaces, so training jobs keep full bandwidth. Also used: Cilium, Cloudflared tunnels, FluxCD, GitHub Actions.
- **Private cloud & GPU homelab:** Bare-metal Kubernetes undercloud with a KubeVirt overcloud, Ceph/Linstor storage, Envoy Gateway, FluxCD and CloudNativePG. I use NVIDIA GPU passthrough to test LLM inference with AIBRIX and LLM-D, and try new platform ideas here before using them in production.
- **Open source:** [github.com/kubebn/talos-proxmox-kaas](https://github.com/kubebn/talos-proxmox-kaas) (289 stars), Kubernetes as a service on Proxmox with Talos, Cluster API and FluxCD. Also hybrid AWS/on-prem Talos clusters ([github.com/kubebn/aws-talos-terraform-hybrid](https://github.com/kubebn/aws-talos-terraform-hybrid)) and Talos images with custom NVIDIA drivers ([github.com/kubebn/talos-packer-custom-nvidia](https://github.com/kubebn/talos-packer-custom-nvidia)).

## Skills

- **GPU and AI:** Slurm, NVIDIA GPU Operator, MIG, DCGM, InfiniBand/RoCE, passthrough and virtualisation, GPU scheduling, vLLM, SGLang, AIBRIX, Ray, Kubeflow
- **Kubernetes:** bare metal, Talos, EKS, AKS, GKE, OpenShift, vCluster, Cluster API, KubeVirt, Helm
- **Automation:** Terraform, Ansible, Packer, Nomad, Vault, FluxCD, ArgoCD, Argo Rollouts, GitLab CI, GitHub Actions, Python, Bash
- **Networking:** Cilium, eBPF, Istio, Envoy Gateway, WireGuard, MetalLB
- **Security:** Kyverno, OPA, Wiz, Falco, Tetragon, Trivy, OIDC
- **Observability:** Prometheus, Grafana, Mimir, Loki, VictoriaMetrics, OpenTelemetry, Dynatrace
- **Cloud, storage and virtualisation:** AWS, Azure, GCP, OpenStack, Proxmox, QEMU/KVM, VMware, Ceph, Linstor, PostgreSQL

## Education, certifications and languages

- BEng Computer Systems and Networks (2:1), Edinburgh Napier University, 2017
- HND Internetworking Technologies (A), Dundee & Angus College, 2015
- HashiCorp Terraform Associate (2022), ITIL Foundation (2017), CCNA Routing & Switching (2015)
- Languages: English, Latvian, Russian
