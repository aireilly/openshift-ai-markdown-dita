---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Deploy models on the NVIDIA NIM model serving platform {#deploying-models-on-the-NVIDIA-NIM-model-serving-platform}

When you have enabled the **NVIDIA NIM model serving platform**, you can start to deploy NVIDIA-optimized models on the platform.

## Prerequisites

-   You have logged in to Red Hat OpenShift AI.
-   You have enabled the **NVIDIA NIM model serving platform**.
-   You have created a project.
-   You have enabled support for graphic processing units \(GPUs\) in OpenShift AI. This includes installing the Node Feature Discovery Operator and NVIDIA GPU Operator. For more information, see [Installing the Node Feature Discovery Operator](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/specialized_hardware_and_driver_enablement/psap-node-feature-discovery-operator#installing-the-node-feature-discovery-operator_psap-node-feature-discovery-operator) and [Enable NVIDIA GPUs](../configure/enabling-nvidia-gpus.md).

## Procedure

1.  In the left menu, click **Projects**.

    The **Projects** page opens.

2.  Click the name of the project that you want to deploy a model in.

    A project details page opens.

3.  Click the **Deployments** tab.

4.  In the **Deployments** section, perform one of the following actions:

    -   On the **​​NVIDIA NIM model serving platform** tile, click **Select NVIDIA NIM** on the tile, and then click **Deploy model**.
    -   If you have previously selected the NVIDIA NIM model serving type, the **Deployments** page displays **NVIDIA model serving enabled** on the upper-right corner, along with the **Deploy model** button. To proceed, click **Deploy model**.
    The **Deploy model** dialog opens.

5.  Configure properties for deploying your model as follows:

    1.  In the **Model deployment name** field, enter a unique name for the deployment.

    2.  From the **NVIDIA NIM** list, select the NVIDIA NIM model that you want to deploy. For more information, see [Supported Models](https://docs.nvidia.com/nim/large-language-models/latest/supported-models.html)

    3.  In the **NVIDIA NIM storage size** field, specify the size of the cluster storage instance that will be created to store the NVIDIA NIM model.

        !!! note
            When resizing a PersistentVolumeClaim \(PVC\) backed by Amazon EBS in OpenShift AI, you may encounter `VolumeModificationRateExceeded: You’ve reached the maximum modification rate per volume limit.` To avoid this error, wait at least six hours between modifications per EBS volume. If you resize a PVC before the cooldown expires, the Amazon EBS CSI driver \(`ebs.csi.aws.com`\) fails with this error. This error is an Amazon EBS service limit that applies to all workloads using EBS-backed PVCs.

    4.  In the **Number of model server replicas to deploy** field, specify a value.

    5.  From the **Model server size** list, select a value.

6.  From the **Hardware profile** list, select a hardware profile.

7.  Optional: Click **Customize resource requests and limit** and update the following values:

    1.  In the **CPUs requests** field, specify the number of CPUs to use with your model server. Use the list beside this field to specify the value in cores or millicores.

    2.  In the **CPU limits** field, specify the maximum number of CPUs to use with your model server. Use the list beside this field to specify the value in cores or millicores.

    3.  In the **Memory requests** field, specify the requested memory for the model server in gibibytes \(Gi\).

    4.  In the **Memory limits** field, specify the maximum memory limit for the model server in gibibytes \(Gi\).

8.  Optional: In the **Model route** section, select the **Make deployed models available through an external route** checkbox to make your deployed models available to external clients.

9.  To require token authentication for inference requests to the deployed model, perform the following actions:

    1.  Select **Require token authentication**.

    2.  In the **Service account name** field, enter the service account name that the token will be generated for.

    3.  To add an additional service account, click **Add a service account** and enter another service account name.

10. Click **Deploy**.


## Verification

-   Confirm that the deployed model is shown on the **Deployments** tab for the project, and on the **Deployments** page of the dashboard with a checkmark in the **Status** column.

## Additional resources

-   [NVIDIA NIM API reference](https://docs.nvidia.com/nim/large-language-models/latest/api-reference.html)
-   [Supported Models](https://docs.nvidia.com/nim/large-language-models/latest/supported-models.html)
