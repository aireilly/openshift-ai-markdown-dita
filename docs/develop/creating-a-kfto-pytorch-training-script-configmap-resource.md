---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Create a Training Operator PyTorch training script ConfigMap resource {#creating-a-kfto-pytorch-training-script-configmap-resource}

You can create a `ConfigMap` resource to store the Training Operator PyTorch training script.

## Prerequisites

-   Your cluster administrator has installed Red Hat OpenShift AI with the required distributed training components as described in [Install the distributed workloads components](../install/installing-the-distributed-workloads-components.md) \(for disconnected environments, see [Install the distributed workloads components](../install/installing-the-distributed-workloads-components.md)\).
-   You can access the OpenShift Console for the cluster where OpenShift AI is installed.

## About this task

!!! note
    Alternatively, you can use the [example Dockerfile](ref-example-dockerfile-for-a-kfto-pytorch-training-script.md) to include the training script in a custom container image, as described in [Creating a custom training image](creating-a-custom-training-image.md).

## Procedure

1.  Log in to the OpenShift Console.

2.  Create a `ConfigMap` resource, as follows:

    1.  In the **Administrator** perspective, click **Workloads** → **ConfigMaps**.

    2.  From the **Project** list, select your project.

    3.  Click **Create ConfigMap**.

    4.  In the **Configure via** section, select the **YAML view** option.

        The **Create ConfigMap** page opens, with default YAML code automatically added.

3.  Replace the default YAML code with your training-script code.

    For example training scripts, see [Example Training Operator PyTorch training scripts](example-kfto-pytorch-training-scripts.md).

4.  Click **Create**.


## Verification

1.  In the OpenShift Console, in the **Administrator** perspective, click **Workloads** → **ConfigMaps**.
2.  From the **Project** list, select your project.
3.  Click your ConfigMap resource to display the training script details.
