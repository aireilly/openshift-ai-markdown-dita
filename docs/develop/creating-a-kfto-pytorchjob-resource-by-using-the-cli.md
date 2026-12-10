---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Create a Training Operator PyTorchJob resource by using the CLI {#creating-a-kfto-pytorchjob-resource-by-using-the-cli}

You can use the OpenShift CLI \(`oc`\) to create a `PyTorchJob` resource to run the Training Operator PyTorch training script.

## Prerequisites

-   You can access an OpenShift cluster that has multiple worker nodes with supported NVIDIA GPUs or AMD GPUs.
-   Your cluster administrator has configured the cluster as follows:
    -   Installed Red Hat OpenShift AI with the required distributed training components, as described in [Install the distributed workloads components](../install/installing-the-distributed-workloads-components.md) \(for disconnected environments, see [Install the distributed workloads components](../install/installing-the-distributed-workloads-components.md)\).
    -   Configured the distributed training resources, as described in [Managing distributed workloads](../administer/managing-distributed-workloads.md).
-   You can access a workbench that is suitable for distributed training, as described in [Creating a workbench for distributed training](creating-a-workbench-for-distributed-training.md).
-   You have administrator access for the project.
    -   If you created the project, you automatically have administrator access.
    -   If you did not create the project, your cluster administrator must give you administrator access.
-   You have installed the OpenShift CLI \(`oc`\) as described in the appropriate documentation for your cluster:
    -   [Installing the OpenShift CLI](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/cli_tools/openshift-cli-oc#installing-openshift-cli) for OpenShift Container Platform
    -   [Installing the OpenShift CLI](https://docs.redhat.com/en/documentation/red_hat_openshift_service_on_aws/4/html/cli_tools/openshift-cli-oc#installing-openshift-cli) for Red Hat OpenShift Service on AWS

## Procedure

1.  Log in to the OpenShift CLI \(`oc`\), as follows:

    **Logging in to the OpenShift CLI \(`oc`\)**

    ```
    oc login --token=<token> --server=<server>
    ```

    For information about how to find the server and token details, see [Using the cluster server and token to authenticate](using-the-cluster-server-and-token-to-authenticate.dita).

2.  Create a file named `train.py` and populate it with your training script, as follows:

    **Creating the training script**

    ```
    cat <<EOF > train.py
    <paste your content here>
    EOF
    ```

    Replace *&lt;paste your content here&gt;* with your training script content.

    For example training scripts, see [Example Training Operator PyTorch training scripts](example-kfto-pytorch-training-scripts.md).

3.  Create a `ConfigMap` resource to store the training script, as follows:

    **Creating the ConfigMap resource**

    ```
    oc create configmap training-script-configmap --from-file=train.py -n <your-namespace>
    ```

    Replace *&lt;your-namespace&gt;* with the name of your project.

4.  Create a file named `pytorchjob.yaml` to define the distributed training job setup, as follows:

    **Defining the distributed training job**

    ```
    cat <<EOF > pytorchjob.py
    <paste your content here>
    EOF
    ```

    Replace *&lt;paste your content here&gt;* with your training job content.

    For an example training job, see [Example Training Operator PyTorchJob resource for multi-node training](ref-example-kfto-pytorchjob-resource-for-multi-node-training.md).

5.  Create the distributed training job, as follows:

    **Creating the distributed training job**

    ```
    oc apply -f pytorchjob.yaml
    ```


## Verification

1.  Monitor the running distributed training job, as follows:

    **Monitoring the distributed training job**

    ```
    oc get pytorchjobs -n <your-namespace>
    ```

    Replace *&lt;your-namespace&gt;* with the name of your project.

2.  Check the pod logs, as follows:

    **Checking the pod logs**

    ```
    oc logs <pod-name> -n <your-namespace>
    ```

    Replace *&lt;your-namespace&gt;* with the name of your project.

3.  When you want to delete the job, run the following command:

    **Deleting the job**

    ```
    oc delete pytorchjobs/pytorch-multi-node-job -n <your-namespace>
    ```

    Replace *&lt;your-namespace&gt;* with the name of your project.
