---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Model and runtime requirements for the playground {#model-and-runtime-requirements-for-the-playground}

To successfully use the retrieval augmented generation \(RAG\) and Model Context Protocol \(MCP\) features in the playground, the model you deploy must meet specific requirements. Not all models offer the same capabilities.

Consider the following factors when selecting a model for the playground:

Tool calling capabilities
:   The model must support tool calling to interact with the playground’s RAG and MCP features. You must check the model card \(for example, on Hugging Face\) to verify this capability.

Context length
:   Models with larger context windows are recommended for RAG applications. A larger context window allows the model to process more retrieved documents and maintain longer conversation histories.

vLLM version and configuration
:   Tool calling functionality depends heavily on the version of vLLM used in your model serving runtime.

    -   **Version**: Use the latest vLLM version included in Red Hat OpenShift AI for optimal compatibility.
    -   **Runtime arguments**: You must configure specific runtime arguments in the model serving runtime to enable tool calling. Common arguments include \(not exhaustive\):
        -   `--enable-auto-tool-choice`
        -   `--tool-call-parser`
        -   `--chat-template=/opt/app-root/template/<template_file>.jinja`

!!! important
    -   If these requirements are not met, the model might fail to search documents or run tools without returning a clear error message.
    -   Tool calling functionality varies by model family, such as Llama, Mistral, Qwen and so on. See the additional resources for a complete list of supported models, compatible parsers, and template filenames.
    -   When you specify a chat template, use the absolute path `/opt/app-root/template/` to locate the standard Jinja template files provided in the Red Hat OpenShift AI image. For example, `/opt/app-root/template/tool_chat_template_llama3.1_json.jinja`. Do not use relative paths, such as `examples/`. Relative paths cause model deployment to fail.

!!! important
    Multimodal input support in the Gen AI Studio Playground is a Technology Preview feature only. Technology Preview features are not supported with Red Hat production service level agreements \(SLAs\) and might not be functionally complete. Red Hat does not recommend using them in production. These features provide early access to upcoming product features, enabling customers to test functionality and provide feedback during the development process.

To use image upload in the playground, the model must support vision input. The playground identifies vision-capable models through the `opendatahub.io/model-capabilities` annotation on the deployed model resource.

The playground reads the `opendatahub.io/model-capabilities` annotation from the `InferenceService` or `LLMInferenceService` resource. The annotation value is a JSON array of capability strings. To enable image upload, include `"vision"` in the array:

```yaml
metadata:
  annotations:
    opendatahub.io/model-capabilities: '["vision"]'
```

If the annotation is missing, the playground treats the model as text-only. No multimodal controls are enabled. Models without the `"vision"` capability do not display image upload controls. The model catalog lists vision-capable models with the `image-text-to-text` task type, but the catalog task type does not automatically set the playground capability. You must set the `opendatahub.io/model-capabilities` annotation separately on the deployed model resource.

When you create an external endpoint through the UI, you can add the `Vision` capability by using the capability picker in the endpoint creation dialog.

The following table describes an example configuration for the `Qwen/Qwen3-14B-AWQ` model for use in the playground. You can use this as a reference when configuring your own model runtime arguments.

**Example configuration for Qwen/Qwen3-14B-AWQ**

<table>
<thead>
<tr><th>Field</th><th>Configuration Details</th></tr>
</thead>
<tbody>
<tr><td><p><b>Model</b></p></td><td><p>Qwen/Qwen3-14B-AWQ</p></td></tr>
<tr><td><p><b>vLLM Runtime</b></p></td><td><p>vLLM NVIDIA GPU ServingRuntime for KServe</p></td></tr>
<tr><td><p><b>Hardware Profile</b></p></td><td><p>NVIDIA A10G (24GB VRAM)</p></td></tr>
<tr><td><p><b>Custom Runtime Arguments</b></p></td><td><ul><li><p><code>--dtype=auto</code></p></li><li><p><code>--max-model-len=32768</code></p></li><li><p><code>--enable-auto-tool-choice</code></p></li><li><p><code>--tool-call-parser=hermes</code></p></li><li><p><code>--reasoning-parser=qwen3</code></p></li><li><p><code>--gpu-memory-utilization=0.90</code></p></li></ul></td></tr>
</tbody>
</table>

The following table describes an example configuration for a vision-enabled model for use in the playground.

**Example configuration for a vision-enabled model**

<table>
<thead>
<tr><th>Field</th><th>Configuration Details</th></tr>
</thead>
<tbody>
<tr><td><p><b>Model</b></p></td><td><p>A vision-enabled model with the <code>"vision"</code> capability in the <code>opendatahub.io/model-capabilities</code> annotation</p></td></tr>
<tr><td><p><b>vLLM Runtime</b></p></td><td><p>vLLM ServingRuntime for KServe</p></td></tr>
<tr><td><p><b>Hardware Profile</b></p></td><td><p>NVIDIA A10G (24GB VRAM)</p></td></tr>
<tr><td><p><b>Custom Runtime Arguments</b></p></td><td><ul><li><p><code>--dtype=auto</code></p></li><li><p><code>--max-model-len=8192</code></p></li><li><p><code>--gpu-memory-utilization=0.90</code></p></li></ul></td></tr>
</tbody>
</table>

The playground’s audio transcription feature requires a separate Automatic Speech Recognition \(ASR\) model. Audio files are transcribed by the ASR model first, and the resulting text is sent to the conversation model.

Deploy an ASR model, such as OpenAI Whisper, as an InferenceService and annotate it with the `audio-transcription` capability:

```terminal
$ oc annotate inferenceservice <asr_model_name> \
  opendatahub.io/model-capabilities='["audio-transcription"]' \
  -n <project_namespace>
```

where:

-   `<asr_model_name>` specifies the name of the deployed ASR model `InferenceService`.
-   `<project_namespace>` specifies the namespace where the ASR model is deployed.

The ASR model is separate from the conversation model. Your workspace can have one conversation model for chat and one ASR model for transcription deployed at the same time. The ASR model must be registered as an AI asset endpoint to be visible in the playground.

MaaS models are not supported as ASR endpoints. Only namespace-deployed or custom-endpoint ASR models can be used for audio transcription.

## Additional resources

-   [Technology Preview Features Support Scope](https://access.redhat.com/support/offerings/techpreview/)
-   [Tool calling in the vLLM documentation](https://docs.vllm.ai/en/stable/features/tool_calling.html)
