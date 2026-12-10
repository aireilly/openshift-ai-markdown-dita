---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
prodname: Red Hat OpenShift AI
vrm-version: 3.6
---

# Prerequisites for multimodal model serving {#GUID-a7dd5e7b-70fd-4ce6-a42c-e1b7726903c6 .reference}

Review the OpenShift AI, GPU, project, model access, and permission requirements for serving multimodal models.

## Technology Preview scope {#technology-preview-scope .section}

!!! important
    vLLM-Omni model serving is a Technology Preview feature. Technology Preview features are not supported with Red Hat production service level agreements and might not be functionally complete. Red Hat does not recommend using Technology Preview features in production. For more information, see [Technology Preview Features - Scope of Support](https://access.redhat.com/support/offerings/techpreview/).

## Platform requirements {#platform-requirements .section}

-   OpenShift AI 3.6 is installed and model serving is enabled.
-   The Node Feature Discovery Operator and NVIDIA GPU Operator are installed and configured.
-   A project is available for the model deployment.
-   The project has access to an NVIDIA CUDA GPU through a supported HardwareProfile.

## Access requirements {#access-requirements .section}

-   You can create and deploy an InferenceService in the project.
-   You can access the model source and provide any required model credentials.
-   For a gated model, you accepted the model license terms and configured the required credentials.

## Runtime requirements {#runtime-requirements .section}

-   The vLLM-Omni ServingRuntime template is available to the project. An administrator might need to enable the template in the OpenShift AI dashboard.
-   The selected model is one of the validated models or a model that you are evaluating within the limits of the Technology Preview.

<related-links>
&#10;    <link format="markdown" href="rhoai-deploy-vllm-omni.md"/>&#10;    <link format="markdown" href="rhoai-tested-multimodal-model-configurations.md"/>&#10;  
</related-links>
