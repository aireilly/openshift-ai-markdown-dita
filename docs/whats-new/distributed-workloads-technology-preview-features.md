---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Distributed workloads {#GUID-a22820ee-9226-43a1-96ab-8411388ef08a}

Distributed workloads includes the following technology preview features in Red Hat OpenShift AI 3.6.

MPI support for TrainJobs in Kubeflow Trainer v2 \(Technology Preview\)
:   As a Technology Preview in OpenShift AI 3.6, you can run Message Passing Interface \(MPI\) workloads in Distributed Workloads by using Kubeflow Trainer v2 \(KFTv2\). This feature enables multi-node distributed AI training and high-performance computing \(HPC\) workloads that require tightly coupled inter-process communication across nodes. KFTv2 provides a preconfigured `openmpi-cuda` ClusterTrainingRuntime with CUDA-aware OpenMPI and PyTorch support, which runs under OpenShift's default restricted Security Context Constraints \(SCC\) without requiring elevated privileges. Training jobs leverage Kueue gang scheduling to ensure synchronized, simultaneous pod startup across distributed nodes, utilizing CUDA-aware MPI for low-latency inter-node communication alongside NCCL for intra-node GPU acceleration.

## Additional resources

-   [MPI TrainJobs in Kubeflow Trainer v2](../develop/mpi-trainjobs-in-kubeflow-trainer-v2.md)
