---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Benchmark cluster performance for MPI workloads {#benchmarking-cluster-performance-for-mpi-workloads}

Run the OSU micro-benchmarks and a PyTorch DistributedDataParallel \(DDP\) fine-tuning benchmark as MPI TrainJobs to measure how your own cluster performs for MPI workloads.

## Prerequisites

-   You have cluster administrator access.
-   You have installed the OpenShift CLI \(`oc`\) and logged in to your cluster.
-   The cluster has at least two nodes with free capacity. The benchmarks are most meaningful when the ranks run on different nodes.
-   For the GPU benchmarks, the cluster has NVIDIA GPU nodes and the NVIDIA GPU Operator installed.
-   You have cloned the `opendatahub-io/distributed-workloads` repository, and your cluster can pull the benchmark images.

## About this task

!!! note
    **Draft section: pending confirmation by subject matter experts.** These benchmarks do not include performance numbers or baselines. Red Hat does not guarantee latency, bandwidth, or scaling results for MPI TrainJobs. The results depend on your cluster network, nodes, and GPUs.

Use the benchmarks to compare results between clusters, between node configurations, or before and after you change your network setup. The OSU micro-benchmarks measure communication between two MPI ranks. The DDP benchmark measures the step time and throughput of a training workload that uses MPI for gradient synchronization.

## Procedure

1.  Run the DDP fine-tuning benchmark. The benchmark fine-tunes the Qwen2.5-1.5B-Instruct model on the GSM8K data set with the MPI backend.

    1.  Change to the `benchmarks/kftv2-mpi-ddp-sft` directory of the repository.

    2.  Create the benchmark runtime.

        ```terminal
        $ oc apply -f mpi-runtime.yaml
        ```

        The file creates a ClusterTrainingRuntime named `openmpi-cuda-benchmark`.

    3.  Create a project and a config map that contains the training script.

        ```terminal
        $ oc create namespace kftv2-mpi-ddp-sft
        $ oc create configmap mpi-ddp-sft-scripts --from-file=train_sft_ddp.py -n kftv2-mpi-ddp-sft
        ```

    4.  Optional: Edit `trainjob.yaml` to change the benchmark. Set training parameters such as `BENCH_MAX_STEPS`, `BENCH_BATCH_SIZE`, and `BENCH_MAX_SEQ_LENGTH` in `spec.trainer.env`. Set the infrastructure parameters `numNodes`, `nvidia.com/gpu`, `memory`, and `cpu` in `spec.trainer.resourcesPerNode`.

    5.  Submit the TrainJob.

        ```terminal
        $ oc create -f trainjob.yaml
        ```

    6.  Watch the pods and stream the launcher logs.

        ```terminal
        $ oc get pods -n kftv2-mpi-ddp-sft -w
        $ oc logs -n kftv2-mpi-ddp-sft -l batch.kubernetes.io/job-name=<job_name>-launcher-0 --tail=-1 -f
        ```

        where:

        `<job_name>`
        :   Specifies the generated name of the TrainJob.

        When the job completes, the launcher log ends with a benchmark summary that includes the average step time, the average throughput, and the peak GPU memory. Record these values to compare runs.

    7.  Delete the benchmark resources when you finish.

        ```terminal
        $ oc delete trainjobs -n kftv2-mpi-ddp-sft --all
        $ oc delete namespace kftv2-mpi-ddp-sft
        ```

        The benchmark uses `float32` and a model of about 1.5 billion parameters because of the MPI limits that are described in [MPI TrainJob startup issues](mpi-trainjob-startup-issues.md). Do not replace the model with one of more than about 2.1 billion parameters.

2.  Run the OSU micro-benchmarks.

    1.  Change to the `benchmarks/osu-benchmarks` directory of the repository.

    2.  Create the project that the manifests use.

        ```terminal
        $ oc create namespace mpi-benchmarks
        ```

    3.  Create the benchmark runtime and TrainJob. For CPU, use the `mpi-runtime-cpu.yaml` and `osu-trainjob-cpu.yaml` files. For GPU, use the `mpi-runtime-gpu.yaml` and `osu-trainjob-gpu.yaml` files.

        ```terminal
        $ oc apply -f mpi-runtime-cpu.yaml
        $ oc apply -f osu-trainjob-cpu.yaml -n mpi-benchmarks
        ```

    4.  View the benchmark output in the launcher log.

        ```terminal
        $ oc logs -n mpi-benchmarks -l batch.kubernetes.io/job-name=osu-benchmark-test-launcher-0 --tail=-1
        ```

        For the GPU benchmark, the TrainJob is named `osu-benchmark-gpu`, so the launcher job name is `osu-benchmark-gpu-launcher-0`.

        The CPU benchmark forces the TCP transport. The GPU benchmark runs device-to-device latency, bandwidth, bidirectional bandwidth, and all-reduce tests.

    5.  Delete the benchmark resources when you finish.

        ```terminal
        $ oc delete namespace mpi-benchmarks
        ```


## Verification

-   The DDP benchmark TrainJob shows the `Complete` condition, and the launcher log contains the benchmark summary.
-   The OSU launcher log contains the output of each benchmark and ends without errors.

## Additional resources

-   [MPI benchmarks in the distributed-workloads repository](https://github.com/opendatahub-io/distributed-workloads/tree/main/benchmarks)
-   [The openmpi-cuda and openmpi-cpu ClusterTrainingRuntimes](openmpi-clustertrainingruntimes.md)
