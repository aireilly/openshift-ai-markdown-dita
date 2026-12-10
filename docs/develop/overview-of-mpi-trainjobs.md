---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Overview of MPI TrainJobs in Kubeflow Trainer v2 {#overview-of-mpi-trainjobs}

You can run Message Passing Interface \(MPI\) workloads on Red Hat OpenShift AI as TrainJobs by using Kubeflow Trainer v2. MPI TrainJobs support high-performance computing workloads that use MPI for low-latency communication between processes.

OpenShift AI provides OpenMPI runtimes and training images, so you do not need to build the MPI infrastructure yourself. You supply the command and, if needed, the files that your application runs.

## How an MPI TrainJob works {.section}

When you create a TrainJob that references an OpenMPI runtime, Kubeflow Trainer creates a JobSet that contains two kinds of pods:

Launcher pod
:   Runs the `mpirun` command from your `trainer.command` field. The launcher also runs as one MPI rank, because the runtime sets `runLauncherAsNode: true`.

Node pods
:   Run an SSH daemon on port `2222`. The launcher connects to these pods to start the remaining MPI processes.

Kubeflow Trainer supplies the MPI hostfile and the SSH keys, so you do not pass the `-np` argument to `mpirun`. The TrainJob succeeds when the launcher completes successfully.

The launcher starts only after the node pods are ready. The launcher also waits, for up to 60 seconds, for every hostname in the MPI hostfile to resolve. These two checks prevent startup failures when the launcher runs before the node pods are reachable.

!!! note
    During startup, the launcher pod might temporarily enter a `CrashLoopBackOff` state if it is created before the worker daemons are fully available. This is an expected part of the startup sequence, and the pod reconciles and retries successfully after the node pods are ready.

## When to use MPI TrainJobs {.section}

Use an MPI runtime when your application depends on MPI, for example:

-   Your code uses the PyTorch `mpi` distributed backend or calls MPI libraries directly.
-   You run a high-performance computing workload that expects `mpirun` to start the processes.
-   You want to test MPI communication between pods on your cluster.

Use another runtime, such as `torch-distributed`, when you run standard PyTorch distributed training that does not need MPI. The `torch-distributed` runtime uses `torchrun` and does not require SSH between pods.

## Supported runtimes {.section}

The following table lists the runtime to choose for each type of workload.

| Workload | Runtime |
|---|---|
| CPU only | `openmpi-cpu` |
| NVIDIA CUDA GPU | `openmpi-cuda` |

## Technology Preview scope and limitations {.section}

In this release, MPI TrainJobs have the following limitations:

-   Only OpenMPI 4.1 is available. The runtimes do not support Intel MPI or MPICH.
-   The runtimes support CPU and NVIDIA CUDA GPUs only. AMD ROCm GPUs are not supported.
-   OpenShift AI does not configure RDMA, InfiniBand, RoCE, GPUDirect, process affinity, or a cluster fabric for MPI workloads.
-   OpenShift AI does not guarantee latency, bandwidth, or scaling results. A successful MPI run shows only that MPI communication works.
-   The runtimes do not distribute application scripts, data sets, or checkpoints to the pods. You must make files available to every rank through the runtime image or through storage that you mount in each pod.
-   The setting `trainer.numNodes` controls the number of MPI participants. It does not require the pods to run on different physical nodes.
-   The OpenShift AI dashboard and the Kubeflow SDK provide no MPI-specific controls, such as progress tracking or just-in-time checkpointing. The SDK checkpointing features that use `output_dir`, `data_connection_name`, and `PeriodicCheckpointConfig` apply only to `TransformersTrainer` jobs, not to MPI TrainJobs. For an MPI TrainJob, implement checkpoint save and load in your application, and use storage that you mount in every pod.
-   IBM Power and IBM Z are not supported for MPI TrainJobs.

<related-links>
&#10;    <link href="openmpi-clustertrainingruntimes.md" format="markdown">&#10;      <linktext>The openmpi-cuda and openmpi-cpu ClusterTrainingRuntimes</linktext>&#10;    </link>&#10;    <link href="running-an-mpi-trainjob-by-using-a-manifest.md" format="markdown">&#10;      <linktext>Run an MPI TrainJob by using a manifest</linktext>&#10;    </link>&#10;    <link href="configuring-model-checkpointing-for-distributed-training-with-kubeflow-trainerv2.md" format="markdown">&#10;      <linktext>Configure model checkpointing for distributed training with Kubeflow Trainer V2</linktext>&#10;    </link>&#10;    <link format="html" href="https://access.redhat.com/articles/rhoai-supported-configs-3.x" scope="external">&#10;      <linktext>Red Hat OpenShift AI: Supported Configurations</linktext>&#10;    </link>&#10;    <link format="html" href="https://access.redhat.com/support/offerings/techpreview" scope="external">&#10;      <linktext>Technology Preview Features Support Scope</linktext>&#10;    </link>&#10;  
</related-links>
