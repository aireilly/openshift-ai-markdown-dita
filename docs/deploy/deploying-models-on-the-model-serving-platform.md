---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Deploy models by using the wizard UI {#deploying-models-on-the-model-serving-platform}

You can deploy generative AI \(gen AI\) or predictive AI models on the model serving platform by using the **Deploy a model** wizard. The wizard allows you to configure your model, including specifying its location and type, selecting a serving runtime, assigning a hardware profile, and setting advanced configurations like external routes and token authentication.

## Prerequisites

To successfully deploy a model, you must meet the following prerequisites.

-   You have logged in to Red Hat OpenShift AI.
-   You have installed KServe and enabled the model serving platform.
-   You have enabled a preinstalled or custom model-serving runtime.
-   You have created a project.
-   You have access to S3-compatible object storage, a URI-based repository, an OCI-compliant registry or a persistent volume claim \(PVC\) and have added a connection to your project. For more information about adding a connection, see [Add a connection to your project](../develop/adding-a-connection-to-your-project.md).
-   If you want to use graphics processing units \(GPUs\) with your model server, you have enabled GPU support in OpenShift AI. If you use NVIDIA GPUs, see [Enable NVIDIA GPUs](../configure/enabling-nvidia-gpus.md). If you use AMD GPUs, see [AMD GPU integration](../configure/amd-gpu-integration.md).

Meet the requirements for the specific runtime you intend to use.

-   **Caikit-TGIS runtime**
    -   To use the Caikit-TGIS runtime, you have converted your model to Caikit format. For an example, see [Converting Hugging Face Hub models to Caikit format](https://github.com/opendatahub-io/caikit-tgis-serving/blob/main/demo/kserve/built-tip.md#bootstrap-process) in the [caikit-tgis-serving](https://github.com/opendatahub-io/caikit-tgis-serving/tree/main) repository.
-   **vLLM NVIDIA GPU ServingRuntime for KServe**
    -   To use the **vLLM NVIDIA GPU ServingRuntime for KServe** runtime, you have enabled GPU support in OpenShift AI and have installed and configured the Node Feature Discovery Operator on your cluster. For more information, see [Installing the Node Feature Discovery Operator](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/specialized_hardware_and_driver_enablement/psap-node-feature-discovery-operator#installing-the-node-feature-discovery-operator_psap-node-feature-discovery-operator) and [Enable NVIDIA GPUs](../configure/enabling-nvidia-gpus.md).
-   **vLLM CPU ServingRuntime for KServe**
    -   To use the VLLM runtime on IBM Z and IBM Power, use the **vLLM CPU ServingRuntime for KServe**. You cannot use GPU accelerators with IBM Z and IBM Power architectures. For more information, see [Red Hat OpenShift Multi Architecture Component Availability Matrix](https://access.redhat.com/solutions/7109527).
-   **vLLM Intel Gaudi Accelerator ServingRuntime for KServe**
    -   To use the **vLLM Intel Gaudi Accelerator ServingRuntime for KServe** runtime, you have enabled support for hybrid processing units \(HPUs\) in OpenShift AI. This includes installing the Intel Gaudi Base Operator and configuring a hardware profile. For more information, see [Intel Gaudi Base Operator OpenShift installation](https://docs.habana.ai/en/latest/Installation_Guide/Additional_Installation/OpenShift_Installation/index.html#openshift-installation) in the AMD documentation and [Working with hardware profiles](https://docs.redhat.com/en/documentation/red_hat_openshift_ai_self-managed/3.5/html/working_with_accelerators/working-with-hardware-profiles_accelerators).
-   **vLLM AMD GPU ServingRuntime for KServe**
    -   To use the **vLLM AMD GPU ServingRuntime for KServe** runtime, you have enabled support for AMD graphic processing units \(GPUs\) in OpenShift AI. This includes installing the AMD GPU operator and configuring a hardware profile. For more information, see [Deploying the AMD GPU operator on OpenShift](https://instinct.docs.amd.com/projects/gpu-operator/en/latest/installation/openshift-olm.html) and [Working with hardware profiles](https://docs.redhat.com/en/documentation/red_hat_openshift_ai_self-managed/3.5/html/working_with_accelerators/working-with-hardware-profiles_accelerators).
-   **vLLM Spyre AI Accelerator ServingRuntime for KServe**

    !!! important
        Support for IBM Spyre AI Accelerators on x86 is currently available in Red Hat OpenShift AI <ph conref="../shared/variables.dita#variables/product-version"/> as a Technology Preview feature. Technology Preview features are not supported with Red Hat production service level agreements \(SLAs\) and might not be functionally complete. Red Hat does not recommend using them in production. These features provide early access to upcoming product features, enabling customers to test functionality and provide feedback during the development process.

        For more information about the support scope of Red Hat Technology Preview features, see [Technology Preview Features Support Scope](https://access.redhat.com/support/offerings/techpreview/).

    !!! important
        Support for IBM Spyre AI Accelerators on ppc64le is currently available in Red Hat OpenShift AI <ph conref="../shared/variables.dita#variables/product-version"/> as a General Availability \(GA\) feature.

    -   To use the **vLLM Spyre AI Accelerator ServingRuntime for KServe** runtime on x86, you have installed the Spyre Operator and configured a hardware profile. For more information, see [Spyre operator image](https://catalog.redhat.com/en/software/containers/ibm-aiu/spyre-operator/688a1121575e62c686a471d4) and [Working with hardware profiles](https://docs.redhat.com/en/documentation/red_hat_openshift_ai_self-managed/3.5/html/working_with_accelerators/working-with-hardware-profiles_accelerators).
    -   To use the **vLLM Spyre AI Accelerator ServingRuntime for KServe** runtime on ppc64le, you have installed the Spyre Operator and configured a hardware profile. For more information, see [Spyre operator image](https://catalog.redhat.com/en/software/containers/ibm-aiu/spyre-operator/688a1121575e62c686a471d4) and [Working with hardware profiles](https://docs.redhat.com/en/documentation/red_hat_openshift_ai_self-managed/3.5/html/working_with_accelerators/working-with-hardware-profiles_accelerators).
-   **vLLM Spyre s390x ServingRuntime for KServe**
    -   To use the **vLLM Spyre s390x ServingRuntime for KServe** runtime on IBM Z, you have installed the Spyre Operator and configured a hardware profile. For more information, see [Spyre operator image](https://catalog.redhat.com/en/software/containers/ibm-aiu/spyre-operator/688a1121575e62c686a471d4) and [Working with hardware profiles](https://docs.redhat.com/en/documentation/red_hat_openshift_ai_self-managed/3.5/html/working_with_accelerators/working-with-hardware-profiles_accelerators).

## Procedure

1.  In the left menu, click **Projects**.

2.  Click the name of the project that you want to deploy a model in.

    A project details page opens.

3.  Click the **Deployments** tab.

4.  Click **Deploy model**.

    The **Deploy a model** wizard opens.

5.  In the **Model details** section, provide information about the model:

    1.  From the **Model location** list, specify where your model is stored and complete the connection detail fields.

        !!! note
            -   The **OCI-compliant registry**, **S3 compatible object storage**, and **URI** options are preinstalled connection types. Additional options might be available if your OpenShift AI administrator added them.
            -   If you have uploaded model files to a persistent volume claim \(PVC\) and the PVC is attached to your workbench, the **Cluster storage** option becomes available in the **Model location** list. Use this option to select the PVC and specify the path to the model file.

    2.  From the **Model type** list, select the type of model that you are deploying, **Predictive** or **Generative AI model**.

    3.  Click **Next**.

6.  In the **Model deployment** section, configure the deployment:

    1.  In the **Model deployment name** field, enter a unique name for your model deployment.

    2.  In the **Description** field, enter a description of your deployment.

    3.  From the **Hardware profile** list, select a hardware profile.

    4.  Optional: To modify the default resource allocation, click **Customize resource requests and limits** and enter new values for the CPU and Memory requests and limits.

    5.  In the **Serving runtime** field, select one of the following options:

        <div>

        -   **Auto-select the best runtime for your model based on model type, model format, and hardware profile**

            The system analyzes the selected model framework and your available hardware profiles to recommend a serving runtime.

        -   **Select from a list of serving runtimes, including custom ones**

            Select this option to manually choose a runtime from the list of global and project-scoped serving runtime templates.

            For more information about how the system determines the best runtime and administrator overrides, see [Automatic selection of serving runtimes](automatic-selection-of-serving-runtimes.md).

        </div>

    6.  Optional: If you selected a **Predictive model** type, select a framework from the **Model framework \(name - version\)** list. This field is hidden for Generative AI models.

    7.  In the **Number of model server replicas to deploy** field, specify a value.

    8.  Click **Next**.

7.  In the **Advanced settings** section, configure advanced options:

    1.  Optional: \(Generative AI models only\) Select the **Add as AI asset endpoint** checkbox if you want to add your model’s endpoint to the **Gen AI studio** → **AI asset endpoints** page.

        <div>

        1.  In the **Use case** field, enter the types of tasks that your model performs, such as chat, multimodal, or natural language processing.

            !!! note
                You must add your model as an AI asset endpoint to test your model on the **Gen AI studio** → **playground** page.

            If you enabled the endpoint, enter the types of tasks that your model performs in the **Use case** field.

        </div>

    2.  Optional: Select the **Model access** checkbox to make your model deployment available through an external route.

    3.  Optional: To require token authentication for inference requests to the deployed model, select **Require token authentication**.

    4.  In the **Service account name** field, enter the service account name that the token will be generated for.

    5.  To add an additional service account, click **Add a service account** and enter another service account name.

    6.  Optional: Select **Add custom runtime arguments** or **Add custom runtime environment variables** to add configuration parameters to your deployment.

    7.  In the **Deployment strategy** section, select **Rolling update** or **Recreate**.

        !!! note
            The **Recreate** deployment strategy is available for all runtimes except **Distributed inference with llm-d**. If you select the **Distributed inference with llm-d** runtime, the deployment strategy options are not displayed and the system defaults to the **Recreate** strategy.

8.  Click **Deploy**.


## Verification

-   Confirm that the deployed model is shown on the **Deployments** tab for the project, and on the **Deployments** page of the dashboard with a checkmark in the **Status** column.

## Additional resources

-   [Model-serving runtimes for accelerators](model-serving-runtimes-for-accelerators.md)
-   [Adding a custom model-serving runtime](adding-a-custom-model-serving-runtime.dita)
-   [Deployment strategies for resource optimization](deployment-strategies-for-resource-optimization.md)
