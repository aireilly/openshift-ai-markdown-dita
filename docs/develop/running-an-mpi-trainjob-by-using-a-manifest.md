---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Run an MPI TrainJob by using a manifest {#running-an-mpi-trainjob-by-using-a-manifest}

Create a TrainJob manifest that references an OpenMPI runtime to run a multi-node MPI workload on CPU or NVIDIA GPUs. You can also submit the job to a Kueue queue so that Kueue admits all of its pods together.

## Prerequisites

-   Kubeflow Trainer v2 is enabled in OpenShift AI, and you can create TrainJobs in your project.
-   The JobSet Operator is installed on your cluster.
-   You have installed the OpenShift CLI \(`oc`\), logged in, and selected the project where you want to run the job.
-   The cluster has enough CPU and memory for two MPI pods.
-   To use GPUs, the cluster has one NVIDIA GPU available for each MPI rank.
-   Your cluster administrator has installed the `openmpi-cpu` or `openmpi-cuda` ClusterTrainingRuntime. To verify, run `oc get clustertrainingruntime openmpi-cpu`.
-   To use Kueue, your cluster administrator has configured Kueue for your project, and a `LocalQueue` resource exists in your project.

## Procedure

1.  Create a file named `mpi-quickstart.yaml` with the following content. The example runs a two-rank `all_reduce` operation on CPU.

    ```yaml
    apiVersion: trainer.kubeflow.org/v1alpha1
    kind: TrainJob
    metadata:
      name: mpi-quickstart
    spec:
      runtimeRef:
        apiGroup: trainer.kubeflow.org
        kind: ClusterTrainingRuntime
        name: openmpi-cpu
      trainer:
        numNodes: 2
        numProcPerNode: 1
        command:
        - mpirun
        - python
        - -c
        - |
          import torch
          import torch.distributed as dist
          dist.init_process_group(backend="mpi")
          rank = dist.get_rank()
          world_size = dist.get_world_size()
          value = torch.tensor([rank + 1], dtype=torch.float32)
          dist.all_reduce(value)
          assert world_size == 2 and value.item() == 3
          print(f"MPI rank {rank}/{world_size}: sum={value.item()}", flush=True)
          dist.destroy_process_group()
        env:
        - name: OMPI_MCA_pml
          value: ob1
        - name: OMPI_MCA_btl
          value: self,tcp
        resourcesPerNode:
          requests:
            cpu: "2"
            memory: 2Gi
          limits:
            cpu: "2"
            memory: 2Gi
    ```

    -   `spec.runtimeRef` selects the `openmpi-cpu` ClusterTrainingRuntime.
    -   `spec.trainer.numNodes` sets the number of MPI participants. The launcher counts as one participant, so `numNodes: 2` and `numProcPerNode: 1` start two MPI processes.
    -   `spec.trainer.command` starts the program with `mpirun`. Kubeflow Trainer supplies the hostfile, so do not pass the `-np` argument.
    -   `spec.trainer.env` sets the OpenMPI transport to TCP.
    -   `spec.trainer.resourcesPerNode` sets the CPU and memory for each node pod.
2.  Create the TrainJob and wait for it to complete.

    ```terminal
    $ oc apply -f mpi-quickstart.yaml
    $ oc wait --for=condition=Complete trainjob/mpi-quickstart --timeout=20m
    ```

3.  To run the job on NVIDIA GPUs, change the manifest as follows.

    1.  Set `spec.runtimeRef.name` to `openmpi-cuda`.

    2.  Add `nvidia.com/gpu: "1"` to both `requests` and `limits` under `spec.trainer.resourcesPerNode`.

    3.  In the Python program, create the tensor on the GPU, for example `value = torch.tensor([rank + 1], dtype=torch.float32, device="cuda:0")`.

4.  To run on more nodes or with more processes, change `spec.trainer.numNodes` and `spec.trainer.numProcPerNode`, and set `resourcesPerNode` to match. For GPU jobs, request at least as many GPUs for each node as the processes that run on it.

5.  To make the pods run on different physical nodes, add a pod anti-affinity rule to the `launcher` and `node` replicated jobs by using `spec.runtimePatches`. By default, `numNodes` does not require separate physical nodes.

6.  To submit the job to Kueue, add the queue label to `metadata.labels` in the TrainJob.

    ```yaml
    metadata:
      name: mpi-quickstart
      labels:
        kueue.x-k8s.io/queue-name: <local_queue_name>
    ```

    where:

    `<local_queue_name>`
    :   Specifies the name of the `LocalQueue` resource in your project.

    Kueue admits the launcher and node pods as one workload, so the job starts only when the queue has quota for all requested resources. Admission does not mean that every pod reaches the `Running` state at the same time. If you deactivate a Kueue workload and then reactivate it, Kubeflow Trainer recreates the launcher and node pods.

7.  Make your application files available to every rank. The runtime does not distribute scripts, data sets, or checkpoints. Mount a `ConfigMap` or a persistent volume claim \(PVC\) in both the `launcher` and `node` replicated jobs by using `spec.runtimePatches`, or include the files in a custom image. If the pods run on different physical nodes, create the PVC with the `ReadWriteMany` \(RWX\) access mode so that every pod can mount it.


## Verification

Verify that the job completed and that both ranks ran. For more information, see [Verify an MPI TrainJob and view logs](verifying-an-mpi-trainjob.md).

## Additional resources

-   [The openmpi-cuda and openmpi-cpu ClusterTrainingRuntimes](openmpi-clustertrainingruntimes.md)
-   [Run an MPI TrainJob by using the Kubeflow SDK](running-an-mpi-trainjob-by-using-the-kubeflow-sdk.md)
