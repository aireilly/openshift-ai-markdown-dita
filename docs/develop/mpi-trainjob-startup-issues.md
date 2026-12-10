---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Troubleshoot MPI TrainJob startup issues {#mpi-trainjob-startup-issues}

Use this reference to diagnose common problems when an MPI TrainJob starts, and to see which problems the 3.6 images and runtimes already prevent.

The launcher pod is in the `CrashLoopBackOff` state, or its log reports that an MPI host did not resolve
:   Cause: The launcher started before the JobSet DNS records for all MPI hostnames were published, so the first `mpirun` attempt failed.

    In this release, the `mpirun` wrapper waits up to 60 seconds for every hostname in the hostfile to resolve before it starts OpenMPI. A short wait at startup is normal. The launcher log shows the message `Waiting for MPI host '<hostname>' to resolve`.

    If the log shows `MPI host '<hostname>' did not resolve within 60 seconds`, the node pod for that hostname did not become reachable. Check that the node pods are running and ready, and review the pod events:

    ```terminal
    $ oc get pods -l jobset.sigs.k8s.io/jobset-name=<trainjob_name>
    $ oc describe pod <node_pod_name>
    ```

    where:

    `<trainjob_name>`
    :   Specifies the name of your TrainJob.

    `<node_pod_name>`
    :   Specifies the name of a node pod that is not ready.

    To skip the wait while you diagnose a name-resolution problem, set `RHOAI_TRAINER_ENABLE_MPI_HOST_WAIT` to `false` in `spec.trainer.env`.

The launcher pod does not start
:   Cause: The launcher depends on the node replicated job reaching the `Ready` status, so it does not start until the node pods pass their readiness probe on port `2222`. Node pods that remain `Pending`, for example because the cluster has no free GPUs or because Kueue has not admitted the workload, keep the launcher from starting.

    Resolution: Run `oc describe pod` on the node pods and check for scheduling events. If you use Kueue, run `oc get workloads` and verify that the workload is admitted.

The pods remain `Pending` and the Kueue workload is not admitted
:   Cause: Kueue admits the launcher and node pods together, so the queue must have quota for all requested CPU, memory, and GPUs.

    Resolution: Reduce `numNodes` or `resourcesPerNode`, or ask your cluster administrator to increase the quota in the `ClusterQueue`.

The program cannot find a script, data set, or checkpoint
:   Cause: The MPI runtime does not distribute files. A file that exists only on the launcher is missing on the other ranks.

    Resolution: Make the files available to every rank, either through the image or through storage that you mount in both the `launcher` and `node` replicated jobs. If you mount a persistent volume claim and the pods run on different physical nodes, the claim must use the `ReadWriteMany` \(RWX\) access mode.

A CUDA job fails to find a GPU
:   Cause: The TrainJob does not request GPUs. The `openmpi-cuda` runtime does not set GPU resources.

    Resolution: Add `nvidia.com/gpu` to `requests` and `limits` under `spec.trainer.resourcesPerNode`.

A CUDA collective operation fails with `IndexError: map::at`
:   Cause: The MPI backend in the CUDA image supports only `float32` for CUDA collective operations. Half-precision types, `float16` and `bfloat16`, have no MPI datatype mapping.

    Resolution: Use `float32` tensors for MPI collective operations on the GPU.

A gradient synchronization fails with `MPI_ERR_COUNT: invalid count argument`
:   Cause: PyTorch DistributedDataParallel groups gradients into a single buffer, and the element count of that buffer exceeds the MPI `int32` count limit for models with more than about 2.1 billion `float32` parameters.

    Resolution: Use a smaller model, or use a runtime other than MPI for training that model.

MPI does not start on a cluster that allows a very large number of open file descriptors
:   Cause: The launcher inherits a very high open-file limit from the node, and OpenMPI does not start.

    In this release, the `mpirun` wrapper lowers the limit to 65536 before it starts OpenMPI, so this problem does not normally occur. If your application needs a different limit, set `MPIRUN_MAX_NOFILE` in `spec.trainer.env` to the maximum that you want.

## Additional resources

-   [Verify an MPI TrainJob and view logs](verifying-an-mpi-trainjob.md)
-   [MPI training images](mpi-training-images.md)
