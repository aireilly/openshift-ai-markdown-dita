---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
prodname: Red Hat OpenShift AI
vrm-version: 3.6
---

# Tested multimodal model configurations {#GUID-371f1fee-d9cf-4585-9235-6a3b63751d07 .reference}

Review model, workload, endpoint, and NVIDIA GPU configurations validated for multimodal model serving on OpenShift AI.

## Technology Preview scope {#technology-preview-scope .section}

!!! important
    vLLM-Omni model serving is a Technology Preview feature. Technology Preview features are not supported with Red Hat production service level agreements and might not be functionally complete. Red Hat does not recommend using Technology Preview features in production. For more information, see [Technology Preview Features - Scope of Support](https://access.redhat.com/support/offerings/techpreview/).

## Validated configurations {#validated-configurations .section}

These configurations were validated on OpenShift AI using the vLLM-Omni ServingRuntime template with model deployments that use NVIDIA CUDA GPUs.

The models in this table are validated for vLLM-Omni model serving in Technology Preview. They are not validated in the Red Hat AI catalog. Catalog validation requires a generally available product.

vLLM-Omni model serving supports English only. Hardware requirements vary by model and workload.

| Model | Workload | Inference endpoints | Validated configuration |
|---|---|---|---|
| `Qwen/Qwen3-Omni-30B-A3B-Instruct` | Multimodal chat with text, audio, image, and video inputs, and text and audio outputs | `/v1/chat/completions` | 2 NVIDIA H100 GPUs with approximately 125 GiB of total VRAM in use during testing |
| `black-forest-labs/FLUX.2-klein-4B` | Image generation | `/v1/images/generations`, `/v1/chat/completions` | 1 NVIDIA H100 GPU |
| `black-forest-labs/FLUX.2-dev` | Image generation | `/v1/images/generations`, `/v1/chat/completions` | 2 NVIDIA H100 GPUs with tensor parallelism set to 2 |
| `Qwen/Qwen3-TTS-12Hz-1.7B-CustomVoice` | Text-to-speech | `/v1/audio/speech`, `/v1/audio/voices` | 1 NVIDIA H100 GPU |
| `mistralai/Voxtral-4B-TTS-2603` | Text-to-speech | `/v1/audio/speech` | 1 NVIDIA H100 GPU |
| `k2-fsa/OmniVoice` | Text-to-speech | `/v1/audio/speech` | 1 NVIDIA H100 GPU |

These configurations describe the validation test environment. They do not establish minimum hardware requirements or a product support matrix.

## Additional limitations {#additional-limitations .section}

-   OmniVoice does not support the `/v1/realtime` endpoint. Use `/v1/audio/speech` for text-to-speech workloads.
-   WAN video-generation models are not supported in this release.
