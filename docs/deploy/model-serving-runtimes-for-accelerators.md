---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Model-serving runtimes for accelerators {#model-serving-runtimes-for-accelerators}

OpenShift AI provides support for accelerators through preinstalled model-serving runtimes.

## NVIDIA GPUs {#_nvidia_gpus .section}

You can serve models with NVIDIA graphics processing units \(GPUs\) by using the **vLLM NVIDIA GPU ServingRuntime for KServe** runtime. To use the runtime, you must enable GPU support in OpenShift AI. This includes installing and configuring the Node Feature Discovery Operator on your cluster. For more information, see [Installing the Node Feature Discovery Operator](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/specialized_hardware_and_driver_enablement/psap-node-feature-discovery-operator#installing-the-node-feature-discovery-operator_psap-node-feature-discovery-operator) and [Enable NVIDIA GPUs](../configure/enabling-nvidia-gpus.md).

## Intel Gaudi accelerators {#_intel_gaudi_accelerators .section}

You can serve models with Intel Gaudi accelerators by using the **vLLM Intel Gaudi Accelerator ServingRuntime for KServe** runtime. To use the runtime, you must enable hybrid processing \(HPU\) support in OpenShift AI. This includes installing the Intel Gaudi Base Operator and configuring a hardware profile. For more information, see [Intel Gaudi Base Operator OpenShift installation](https://docs.habana.ai/en/latest/Installation_Guide/Additional_Installation/OpenShift_Installation/index.html#openshift-installation) and [Working with hardware profiles](https://docs.redhat.com/en/documentation/red_hat_openshift_ai_self-managed/3.5/html/working_with_accelerators/working-with-hardware-profiles_accelerators).

For information about recommended vLLM parameters, environment variables, supported configurations and more, see [vLLM with Intel® Gaudi® AI Accelerators](https://github.com/HabanaAI/vllm-fork/blob/habana_main/README_GAUDI.md).

!!! note
    Warm-up is a model initialization and performance optimization step that is useful for reducing cold-start delays and first-inference latency. Depending on the model size, warm-up can lead to longer model loading times.

    While highly recommended in production environments to avoid performance limitations, you can choose to skip warm-up for non-production environments to reduce model loading times and accelerate model development and testing cycles. To skip warm-up, follow the steps described in [Customizing the parameters of a deployed model-serving runtime](customizing-parameters-serving-runtime.md) to add the following environment variable in the **Configuration parameters** section of your model deployment:

    ```
    `VLLM_SKIP_WARMUP="true"`
    ```

## AMD GPUs {#_amd_gpus .section}

You can serve models with AMD GPUs by using the **vLLM AMD GPU ServingRuntime for KServe** runtime. To use the runtime, you must enable support for AMD graphic processing units \(GPUs\) in OpenShift AI. This includes installing the AMD GPU operator and configuring a hardware profile. For more information, see [Deploying the AMD GPU operator on OpenShift](https://instinct.docs.amd.com/projects/gpu-operator/en/latest/installation/openshift-olm.html) in the AMD documentation and [Working with hardware profiles](https://docs.redhat.com/en/documentation/red_hat_openshift_ai_self-managed/3.5/html/working_with_accelerators/working-with-hardware-profiles_accelerators).

## IBM Spyre AI accelerators on x86\_64, IBM Power, and IBM Z {#_ibm_spyre_ai_accelerators_on_x86_64_ibm_power_and_ibm_z .section}

!!! important
    Support for IBM Spyre AI Accelerators on x86\_64 is currently available in Red Hat OpenShift AI <ph conref="../shared/variables.dita#variables/product-version"/> as a Technology Preview feature. Technology Preview features are not supported with Red Hat production service level agreements \(SLAs\) and might not be functionally complete. Red Hat does not recommend using them in production. These features provide early access to upcoming product features, enabling customers to test functionality and provide feedback during the development process.

    For more information about the support scope of Red Hat Technology Preview features, see [Technology Preview Features Support Scope](https://access.redhat.com/support/offerings/techpreview/).

Support for IBM Spyre AI Accelerators on s390x is currently available in Red Hat OpenShift AI 3.0 as a General Availability \(GA\) feature.

Support for IBM Spyre AI Accelerators on IBM Power is currently available in Red Hat OpenShift AI 3.3 as a General Availability \(GA\) feature.

You can serve models with IBM Spyre AI accelerators on x86\_64 by using the **vLLM Spyre AI Accelerator ServingRuntime for KServe** runtime. For IBM Z \(s390x architecture\), use the **vLLM Spyre s390x ServingRuntime for KServe** runtime. For IBM Power \(ppc64le architecture\), use the **vLLM Spyre ppc64le ServingRuntime for KServe** runtime. To use the runtime, you must install the Spyre Operator and configure a hardware profile. For more information, see [Spyre operator image](https://catalog.redhat.com/en/software/containers/ibm-aiu/spyre-operator/688a1121575e62c686a471d4) and [Working with hardware profiles](https://docs.redhat.com/en/documentation/red_hat_openshift_ai_self-managed/3.5/html/working_with_accelerators/working-with-hardware-profiles_accelerators).

## Additional resources

-   [Supported model-serving runtimes](supported-model-serving-runtimes.md)
