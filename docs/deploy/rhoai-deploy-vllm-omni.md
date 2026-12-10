---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
prodname: Red Hat OpenShift AI
vrm-version: 3.6
---

# Deploy multimodal models with vLLM-Omni on OpenShift AI {#rhoai-deploy-vllm-omni .task}

Deploy validated multimodal models by using the vLLM-Omni ServingRuntime template and a supported model location in the OpenShift AI dashboard.

## Prerequisites

-   You have a Red Hat OpenShift AI 3.6 cluster with model serving enabled.
-   Your cluster administrator has installed the NVIDIA GPU Operator and Node Feature Discovery Operator.
-   Your project has access to an NVIDIA CUDA GPU worker node and a supported model location: a persistent volume claim, an OCI modelcar image, S3 storage, or a supported URI.
-   You have permission to create and deploy an InferenceService in your project.
-   If the model is gated, you have accepted its license terms and configured access to the model repository.

## About this task

!!! important
    vLLM-Omni model serving is a Technology Preview feature only. Technology Preview features are not supported with Red Hat production service level agreements \(SLAs\) and might not be functionally complete. Red Hat does not recommend using them in production. These features provide early access to upcoming product features, enabling customers to test functionality and provide feedback during the development process. For more information, see [Technology Preview Features - Scope of Support](https://access.redhat.com/support/offerings/techpreview/).

OpenShift AI provides vLLM-Omni as a ServingRuntime template for NVIDIA CUDA GPUs. Select the template explicitly when you create the model deployment. The Technology Preview supports the following workload types:

-   Qwen3-TTS, Voxtral-TTS, and OmniVoice use the `/v1/audio/speech` endpoint.
-   Image-generation models such as FLUX.2-klein-4B and FLUX.2-dev use the `/v1/images/generations` endpoint.
-   Qwen3-Omni uses `/v1/chat/completions` for multimodal chat.

!!! note
    If you need people to recognize generated speech, do not assume that responses from `/v1/audio/speech` are watermarked. Watermarking is off by default and requires the server-level `--watermark-config` argument. The default vLLM-Omni ServingRuntime in Red Hat OpenShift AI does not provide a supported setting for this argument.

vLLM-Omni model serving supports English and NVIDIA GPUs with Pascal architecture or later. WAN video generation models are not supported. For validated models, endpoints, and GPU configurations, see [Tested multimodal model configurations](rhoai-tested-multimodal-model-configurations.md).

!!! note
    If you use a persistent volume claim for the model, use a `ReadWriteMany` access mode when your storage supports it. With a `ReadWriteOnce` claim, a replacement pod can remain pending while the old pod still holds the volume.

## Procedure

1.  In the OpenShift AI dashboard, open the model-serving settings for your cluster.

2.  Enable the vLLM-Omni ServingRuntime template.

    The vLLM-Omni runtime is marked as Technology Preview or limited support in the dashboard.

3.  In your project, create a model deployment and explicitly select the vLLM-Omni ServingRuntime.

    The runtime is not selected automatically. Select a HardwareProfile that provides an NVIDIA CUDA GPU. For a validated model and GPU combination, see [Tested multimodal model configurations](rhoai-tested-multimodal-model-configurations.md).

4.  Configure the model location and any required model-access credentials.

    Choose the model storage type supported by your deployment workflow. For a gated model, accept the model license terms and configure access to the model repository.

5.  Wait for the deployment to become ready.

    vLLM-Omni initializes multiple model stages, which can exceed the default 600-second engine startup timeout. In testing, Qwen3-Omni took about 17 minutes to initialize on two H100 GPUs.

    The pod remained Running but did not become Ready or restart after the timeout. If the pod does not become Ready, inspect pod events and container logs. Initialization time varies by model, storage speed, and hardware.

6.  Copy the inference endpoint URL for the deployment.

    Use the endpoint shown in the OpenShift AI dashboard. If you access the deployment through an OpenShift Route, verify the route in the project before sending requests.

7.  Verify the deployment by sending a request to the endpoint that corresponds to the selected model.


## Verification

The selected multimodal model is deployed on OpenShift AI and is ready to serve requests through its model-specific OpenAI-compatible endpoint.

## Next steps

Send a request that matches the model workload. See [rhoai-send-inference-requests-to-multimodal-models.md](rhoai-send-inference-requests-to-multimodal-models.md).

If the deployment is not ready or requests fail, verify the selected runtime, model access, GPU profile, endpoint, and OpenShift Route timeout.
