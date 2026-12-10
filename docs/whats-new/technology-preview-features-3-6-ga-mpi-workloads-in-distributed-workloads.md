---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Distributed Workloads {#technology-preview-features-3-6-ga-mpi-workloads-in-distributed-workloads}

Distributed Workloads in Red Hat OpenShift AI 3.6 includes the following technology preview features.

MPI workloads in Distributed Workloads
:   As a Technology Preview in OpenShift AI 3.6, you can run Message Passing Interface \(MPI\) workloads in Distributed Workloads by using Kubeflow Trainer v2 \(KFTv2\). This feature enables multi-node distributed AI training and high-performance computing \(HPC\) workloads that require tightly coupled inter-process communication across nodes. KFTv2 provides a preconfigured openmpi-cuda ClusterTrainingRuntime with CUDA-aware OpenMPI and PyTorch support, which runs under OpenShift's default restricted Security Context Constraints \(SCC\) without requiring elevated privileges. Training jobs leverage Kueue gang scheduling to ensure synchronized, simultaneous pod startup across distributed nodes, utilizing CUDA-aware MPI for low-latency inter-node communication alongside NCCL for intra-node GPU acceleration.
