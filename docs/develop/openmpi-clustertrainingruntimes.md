---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# The openmpi-cuda and openmpi-cpu ClusterTrainingRuntimes {#openmpi-clustertrainingruntimes}

OpenShift AI provides the `openmpi-cuda` and `openmpi-cpu` ClusterTrainingRuntime resources for MPI TrainJobs. Use this reference to choose a runtime and to understand its key fields.

## Runtime selection {.section}

| Workload | Runtime | Image |
|---|---|---|
| CPU only | `openmpi-cpu` | `odh-th-torch-cpu-py312` |
| NVIDIA CUDA GPU | `openmpi-cuda` | `odh-th-torch-cuda-py312` |

Both runtimes carry the label `trainer.kubeflow.org/framework: openmpi`. For more information about the images, see [MPI training images](mpi-training-images.md).

To check that a runtime is available in your cluster, run the following command:

```terminal
$ oc get clustertrainingruntime openmpi-cuda openmpi-cpu
```

## Key fields {.section}

The two runtimes are identical except for the container image. The following YAML shows the structure of the `openmpi-cuda` runtime. The image reference is shortened.

```yaml
apiVersion: trainer.kubeflow.org/v1alpha1
kind: ClusterTrainingRuntime
metadata:
  name: openmpi-cuda
  labels:
    trainer.kubeflow.org/framework: openmpi
spec:
  mlPolicy:
    numNodes: 1
    mpi:
      numProcPerNode: 1
      mpiImplementation: OpenMPI
      sshAuthMountPath: /home/mpiuser/.ssh
      runLauncherAsNode: true
  template:
    spec:
      network:
        publishNotReadyAddresses: true
      successPolicy:
        operator: All
        targetReplicatedJobs:
          - launcher
      replicatedJobs:
        - groupName: default
          name: node
          replicas: 1
          template:
            spec:
              template:
                spec:
                  containers:
                    - name: node
                      image: <odh-th-torch-cuda-py312_image>
                      command:
                        - /usr/local/bin/uid_entrypoint.sh
                        - /usr/sbin/sshd
                      args:
                        - -De
                        - -f
                        - /home/mpiuser/.sshd_config
                      readinessProbe:
                        initialDelaySeconds: 3
                        tcpSocket:
                          port: 2222
        - groupName: default
          name: launcher
          replicas: 1
          dependsOn:
            - name: node
              status: Ready
          template:
            metadata:
              labels:
                trainer.kubeflow.org/trainjob-ancestor-step: trainer
            spec:
              template:
                spec:
                  containers:
                    - name: node
                      image: <odh-th-torch-cuda-py312_image>
```

-   `spec.mlPolicy.numNodes` sets the default number of nodes. A TrainJob overrides it with `spec.trainer.numNodes`.
-   `spec.mlPolicy.mpi.mpiImplementation` is `OpenMPI`. No other implementation is available.
-   `spec.mlPolicy.mpi.numProcPerNode` sets the default number of MPI processes per node. A TrainJob overrides it with `spec.trainer.numProcPerNode`.
-   `spec.mlPolicy.mpi.sshAuthMountPath` is the path where Kubeflow Trainer mounts the SSH keys that the launcher uses to reach the node pods.
-   `spec.mlPolicy.mpi.runLauncherAsNode` is `true`, so the launcher runs as an MPI rank. For example, `numNodes: 2` and `numProcPerNode: 1` start two MPI processes in total.
-   `spec.template.spec.network.publishNotReadyAddresses` is `true`, so hostnames resolve before the node pods report ready.
-   `spec.template.spec.successPolicy` marks the TrainJob as successful when the `launcher` replicated job completes.
-   The `node` replicated job runs `sshd` on port `2222` and uses a TCP readiness probe on that port.
-   `launcher.dependsOn` starts the launcher only after the `node` replicated job reaches the `Ready` status.
-   The `trainer.kubeflow.org/trainjob-ancestor-step: trainer` label on the launcher marks it as the trainer step, so `spec.trainer` settings such as `command` and `resourcesPerNode` apply to it.

The runtime does not request GPUs. To use GPUs, set `spec.trainer.resourcesPerNode` in your TrainJob.

## Additional resources

-   [Run an MPI TrainJob by using a manifest](running-an-mpi-trainjob-by-using-a-manifest.md)
