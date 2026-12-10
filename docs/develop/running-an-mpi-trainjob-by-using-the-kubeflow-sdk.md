---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Run an MPI TrainJob by using the Kubeflow SDK {#running-an-mpi-trainjob-by-using-the-kubeflow-sdk}

Use the Kubeflow Python SDK to submit an MPI TrainJob from a workbench or a Python environment, wait for it to finish, and read its logs.

## Prerequisites

-   Kubeflow Trainer v2 is enabled in OpenShift AI, and you can create TrainJobs in your project.
-   The JobSet Operator is installed on your cluster.
-   You have a Python environment, such as a workbench, with the Kubeflow SDK installed and access to your project.
-   Your cluster administrator has installed the `openmpi-cpu` or `openmpi-cuda` ClusterTrainingRuntime.
-   To use GPUs, the cluster has one NVIDIA GPU available for each MPI rank.
-   To use Kueue, your cluster administrator has configured Kueue for your project, and a `LocalQueue` resource exists in your project.

## Procedure

1.  Create the client and get the runtime.

    ```python
    from kubeflow.trainer import TrainerClient
    
    client = TrainerClient()
    mpi_runtime = client.get_runtime("openmpi-cuda")
    ```

    Use `openmpi-cpu` for CPU-only jobs.

2.  Define the training function and submit the job.

    ```python
    from kubeflow.trainer import CustomTrainer
    from kubeflow.trainer.options import Labels
    
    
    def train_mpi():
        import torch
        import torch.distributed as dist
    
        dist.init_process_group(backend="mpi")
        rank = dist.get_rank()
        world_size = dist.get_world_size()
        value = torch.tensor([rank + 1], dtype=torch.float32, device="cuda:0")
        dist.all_reduce(value)
        print(f"MPI rank {rank}/{world_size}: sum={value.item()}", flush=True)
        dist.destroy_process_group()
    
    
    job_name = client.train(
        trainer=CustomTrainer(
            func=train_mpi,
            num_nodes=2,
            env={
                "OMPI_MCA_pml": "ob1",
                "OMPI_MCA_btl": "self,tcp",
            },
            resources_per_node={
                "cpu": 2,
                "memory": "2Gi",
                "nvidia.com/gpu": 1,
            },
        ),
        runtime=mpi_runtime,
        options=[Labels(labels={"kueue.x-k8s.io/queue-name": "<local_queue_name>"})],
    )
    ```

    where:

    `<local_queue_name>`
    :   Specifies the name of the `LocalQueue` resource in your project. Remove the `options` argument if you do not use Kueue.

    For a CPU-only job, create the tensor without the `device` argument and remove `nvidia.com/gpu` from `resources_per_node`.

3.  Wait for the job to start and to finish.

    ```python
    client.wait_for_job_status(name=job_name, status={"Running", "Complete", "Failed"}, timeout=300)
    client.wait_for_job_status(name=job_name, status={"Complete", "Failed"}, timeout=600)
    ```

4.  Read the job status and logs.

    ```python
    job = client.get_job(name=job_name)
    print(job.status)
    
    for line in client.get_job_logs(name=job_name, follow=False):
        print(line)
    ```


## Verification

The job status is `Complete`, and the logs contain a line for each rank. For more information, see [Verify an MPI TrainJob and view logs](verifying-an-mpi-trainjob.md).

## Additional resources

-   [Run an MPI TrainJob by using a manifest](running-an-mpi-trainjob-by-using-a-manifest.md)
-   [The openmpi-cuda and openmpi-cpu ClusterTrainingRuntimes](openmpi-clustertrainingruntimes.md)
