---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# MPI training images {#mpi-training-images}

The OpenMPI runtimes use the OpenShift AI universal training images, one for CPU and one for NVIDIA CUDA. Use this reference to see which image each runtime uses and which MPI components each image includes.

## Images {.section}

| Image | Used by runtime | Hardware |
|---|---|---|
| `odh-th-torch-cpu-py312` | `openmpi-cpu` | CPU only |
| `odh-th-torch-cuda-py312` | `openmpi-cuda` | NVIDIA CUDA GPUs |

The universal training images start a Jupyter workbench by default and act as a training runtime when a command is provided. The MPI TrainJobs use them as a training runtime.

## Component versions {.section}

| Component | CPU image | CUDA image |
|---|---|---|
| Base operating system | UBI 9 | UBI 9 |
| Python | 3.12 | 3.12 |
| OpenMPI | 4.1 | 4.1.6, built with CUDA support |
| CUDA | Not applicable | 13.0.2 |
| PyTorch | 2.13 | 2.13 |

## MPI components in the images {.section}

Both images include the following MPI components:

-   OpenMPI installed in `/usr/lib64/openmpi`.
-   An `sshd` configuration that listens on port `2222` for the node pods.
-   An `mpirun` and `mpiexec` wrapper in `/usr/local/bin`, which is listed on the `PATH` before the OpenMPI binaries.
-   A startup script, `uid_entrypoint.sh`, that registers the arbitrary user ID that OpenShift assigns to the pod as the `mpiuser` user, with the home directory `/home/mpiuser` and the shell `/bin/sh`. The wrapper automatically prepares a writable location for this non-root user, and the MPI process launch is fully supported to run under the OpenShift default restricted Security Context Constraint \(SCC\).
-   An SSH client configuration that applies only to OpenMPI launches, through the `OMPI_MCA_plm_rsh_args` environment variable. Other SSH connections from the image, such as Git operations over SSH, are not affected.

The CUDA image also includes CUDA-aware OpenMPI and UCX. Direct GPU-to-GPU collective operations can use both NCCL and MPI.

## mpirun wrapper {.section}

The wrapper runs when you call `mpirun` or `mpiexec`. It does the following before it starts OpenMPI:

1.  Waits for the hostnames in the MPI hostfile to resolve. The wait is limited to 60 seconds. If a name does not resolve in that time, the wrapper exits with the error `MPI host '<hostname>' did not resolve within 60 seconds`.
2.  Lowers the open-file limit for the MPI launch to a maximum of 65536 if the inherited limit is higher. On clusters that allow a very large number of open file descriptors, a high inherited limit can prevent MPI from starting.
3.  Appends the SSH options for port `2222` and the `mpiuser` identity to `OMPI_MCA_plm_rsh_args`.

You can change this behavior by setting the following environment variables in `spec.trainer.env` of your TrainJob:

| Variable | Default | Description |
|---|---|---|
| `RHOAI_TRAINER_ENABLE_MPI_HOST_WAIT` | `true` | Set to `false` to skip the hostname wait. |
| `MPIRUN_MAX_NOFILE` | `65536` | Sets the maximum open-file limit that the wrapper applies before it starts OpenMPI. |

## Additional resources

-   [The openmpi-cuda and openmpi-cpu ClusterTrainingRuntimes](openmpi-clustertrainingruntimes.md)
-   [MPI TrainJob startup issues](mpi-trainjob-startup-issues.md)
