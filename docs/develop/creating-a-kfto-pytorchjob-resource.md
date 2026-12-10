---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Create a Training Operator PyTorchJob resource {#creating-a-kfto-pytorchjob-resource}

You can create a `PyTorchJob` resource to run the Training Operator PyTorch training script.

## Prerequisites

-   You can access an OpenShift cluster that has multiple worker nodes with supported NVIDIA GPUs or AMD GPUs.
-   Your cluster administrator has configured the cluster as follows:
    -   Installed Red Hat OpenShift AI with the required distributed training components, as described in [Install the distributed workloads components](../install/installing-the-distributed-workloads-components.md) \(for disconnected environments, see [Install the distributed workloads components](../install/installing-the-distributed-workloads-components.md)\).
    -   Configured the distributed training resources, as described in [Managing distributed workloads](../administer/managing-distributed-workloads.md).
-   You can access a workbench that is suitable for distributed training, as described in [Creating a workbench for distributed training](creating-a-workbench-for-distributed-training.md).
-   You have administrator access for the project.
    -   If you created the project, you automatically have administrator access.
    -   If you did not create the project, your cluster administrator must give you administrator access.

## Procedure

1.  Log in to the OpenShift Console.

2.  Create a `PyTorchJob` resource, as follows:

    1.  In the **Administrator** perspective, click **Home → Search**.

    2.  From the **Project** list, select your project.

    3.  Click the **Resources** list, and in the search field, start typing `PyTorchJob`.

    4.  Select **PyTorchJob**, and click **Create PyTorchJob**.

        The **Create PyTorchJob** page opens, with default YAML code automatically added.

3.  Update the metadata to replace the `name` and `namespace` values with the values for your environment, as shown in the following example:

    ```
    metadata:
      name: pytorch-multi-node-job
      namespace: test-namespace
    ```

4.  Configure the master node, as shown in the following example:

    ```
    spec:
      pytorchReplicaSpecs:
        Master:
          replicas: 1
          restartPolicy: OnFailure
          template:
            metadata:
              labels:
                app: pytorch-multi-node-job
    ```

    1.  In the `replicas` entry, specify `1`. Only one master node is needed.

    2.  To use a ConfigMap resource to provide the training script for the PyTorchJob pods, add the ConfigMap volume mount information, as shown in the following example:

        **Adding the training script from a ConfigMap resource**

        ```
        Spec:
          pytorchReplicaSpecs:
            Master:
              ...
              template:
                spec:
                  containers:
                  - name: pytorch
                    image: registry.redhat.io/rhoai/odh-training-cuda128-torch28-py312-rhel9:v3.0
                    command: ["python", "/workspace/scripts/train.py"]
                    volumeMounts:
                    - name: training-script-volume
                      mountPath: /workspace
                  volumes:
                  - name: training-script-volume
                    configMap:
                      name: training-script-configmap
        ```

    3.  Add the appropriate resource constraints for your environment, as shown in the following example:

        **Adding the resource contraints**

        ```
        SSpec:
          pytorchReplicaSpecs:
            Master:
              ...
              template:
                spec:
                  containers: ...
                  resources:
                    requests:
                          cpu: "4"
                          memory: "8Gi"
                          nvidia.com/gpu: 2    # To use GPUs (Optional)
                    limits:
                          cpu: "4"
                          memory: "8Gi"
                          nvidia.com/gpu: 2
        ```

5.  Make similar edits in the `Worker` section of the `PyTorchJob` resource.

    1.  Update the `replicas` entry to specify the number of worker nodes.


    For a complete example `PyTorchJob` resource, see [Example Training Operator PyTorchJob resource for multi-node training](ref-example-kfto-pytorchjob-resource-for-multi-node-training.md).

6.  Click **Create**.


## Verification

1.  In the OpenShift Console, open the **Administrator** perspective.
2.  From the **Project** list, select your project.
3.  Click **Home → Search → PyTorchJob** and verify that the job was created.
4.  Click **Workloads → Pods** and verify that requested head pod and worker pods are running.
