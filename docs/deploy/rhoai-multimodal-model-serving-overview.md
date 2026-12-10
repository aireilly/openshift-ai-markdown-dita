---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
prodname: Red Hat OpenShift AI
vrm-version: 3.6
---

# Multimodal model serving with OpenShift AI {#rhoai-multimodal-model-serving-overview .concept}

Use the vLLM-Omni ServingRuntime template to deploy validated multimodal models and send requests through OpenShift AI inference endpoints.

## Technology Preview scope {#technology-preview-scope .section}

!!! important
    vLLM-Omni model serving is a Technology Preview feature. Technology Preview features are not supported with Red Hat production service level agreements and might not be functionally complete. Red Hat does not recommend using Technology Preview features in production.

Use the vLLM-Omni ServingRuntime template to deploy a validated model and obtain an inference endpoint. Send a request to verify the response. vLLM-Omni model serving supports English and NVIDIA GPUs with Pascal architecture or later.

Technology Preview capabilities include:

-   A preinstalled KServe serving runtime.
-   KEDA autoscaling patterns based on vLLM-Omni Prometheus metrics. The exposed metrics are pipeline-wide rather than per-stage.
-   Validated voice agent quality targets for about 50 short-utterance turns and 5 to 10 minutes of continuous speech without increased latency or audio degradation.

## Multimodal serving workloads {#multimodal-serving-workloads .section}

The vLLM-Omni ServingRuntime template supports model-specific OpenAI-compatible endpoints. The workload and endpoint depend on the selected model.

-   Text-to-speech models generate audio through `/v1/audio/speech`.
-   Image-generation models generate images through `/v1/images/generations`.
-   Qwen3-Omni provides multimodal chat through `/v1/chat/completions`. The validated configuration also exposes text-generation and audio-transcription endpoints.

## Evaluation workflow {#evaluation-workflow .section}

1.  Verify that the vLLM-Omni ServingRuntime template is available to your project.
2.  Deploy a validated model by using the OpenShift AI dashboard. Choose a supported model location and a HardwareProfile that provides the required NVIDIA GPU resources.
3.  Wait for the deployment to reach Ready status. Multi-stage models can require additional initialization time.
4.  Use the inference endpoint or the OpenShift Route for the deployment.
5.  Send a request that matches the model workload and verify the returned output.

## Known limitations {#known-limitations .section}

-   vLLM-Omni is not supported in FIPS-enabled environments.
-   vLLM-Omni model serving supports English only.
-   The open-weight Voxtral-TTS checkpoint does not support reference-audio voice cloning because it lacks the required components. Only the proprietary Voxtral variant supports this capability, and Red Hat cannot offer that variant.
-   WAN video generation models are not supported.
-   If your workflow needs to identify generated speech with a watermark, the default vLLM-Omni ServingRuntime does not expose a supported way to set the server-level `--watermark-config` argument. Watermarking is off by default, so do not rely on generated audio containing a watermark.
-   The following model families are available in the underlying engine but are not validated or supported:

    -   MiniCPM-o 4.5
    -   MOSS-TTS
    -   Step-Audio2
    -   Higgs-Audio v2 and v3
    -   IndexTTS2
    -   GLM-TTS
    -   Fish-Speech
    -   CosyVoice3
    -   VoxCPM2
    -   SoulX-Singer
    -   Nemotron/Audex
    -   MammothModa2
    -   Wan2.2 video generation

    For tested models that are validated for Technology Preview, see *Tested multimodal mode configurations* in the Related links.

-   OmniVoice does not support the `/v1/realtime` endpoint.
-   Long-lived streaming connections or large requests might require a longer OpenShift Route timeout.

## Metrics for multimodal deployments {#monitoring-multimodal-deployments .section}

If monitoring is configured for the deployment, vLLM-Omni exposes Prometheus-format metrics at the `/metrics` endpoint. Use the endpoint to inspect runtime metrics during evaluation. Configure cluster-wide monitoring separately.

<related-links>
&#10;    <link href="rhoai-tested-multimodal-model-configurations.md" format="markdown"/>&#10;    <link href="rhoai-multimodal-model-serving-prerequisites.md" format="markdown">&#10;      <linktext>Prerequisites for multimodal model serving</linktext>&#10;    </link>&#10;    <link href="rhoai-deploy-vllm-omni.md" format="markdown">&#10;      <linktext>Deploy multimodal models with vLLM-Omni on OpenShift AI</linktext>&#10;    </link>&#10;    <link href="rhoai-send-inference-requests-to-multimodal-models.md" format="markdown">&#10;      <linktext>Send inference requests to multimodal models on OpenShift AI</linktext>&#10;    </link>&#10;  
</related-links>
