---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# vLLM arguments reference {#ref-vllm-arguments}

When you deploy models using Distributed Inference with llm-d, the vLLM runtime handles inference requests. Red Hat AI Inference Server provides comprehensive documentation for vLLM runtime arguments and advanced configuration that you can apply to your llm-d deployments.

For the complete list of vLLM runtime arguments and detailed configuration options, see the following resources:

Argument reference
:   -   [vLLM Server Arguments](https://docs.redhat.com/en/documentation/red_hat_ai_inference_server/latest/html/vllm_server_arguments/key-server-arguments-server-arguments)

Advanced features
:   -   [Extending Red Hat AI Inference Server with Tool Calling Capabilities](https://docs.redhat.com/it/documentation/red_hat_ai_inference_server/latest/html-single/extending_red_hat_ai_inference_server_with_tool_calling_capabilities/index)
-   [Using custom chat templates with models](https://docs.redhat.com/en/documentation/red_hat_ai_inference_server/latest/html/extending_red_hat_ai_inference_server_with_tool_calling_capabilities/tools-using-custom-chat-templates-with-models_tool-calling)

## Common use cases for vLLM arguments {#_common_use_cases_for_vllm_arguments .section}

Configure vLLM runtime arguments to achieve the following goals:

Optimize resource usage
:   -   Reduce GPU memory consumption to fit larger models or enable more concurrent requests. For example, using `--gpu-memory-utilization=0.85` leaves headroom for system operations and prevents out-of-memory errors.
-   Adjust context length limits to match your application’s requirements. For example, use `--max-model-len=8192` for smaller context length to reduce memory requirements.

Improve performance
:   -   Minimize latency in production by controlling log verbosity. For example, using `--disable-access-log-for-endpoints=/health,/metrics,/ping` reduces I/O overhead from logging high-frequency health checks while maintaining visibility into inference requests.
-   Enable faster text generation using speculative decoding. For example, `--speculative-model=<draft-model>` and `--use-v2-block-manager` use a smaller draft model to predict tokens, which is verified by the main model.

Support specific model requirements
:   -   Enable tool calling with custom models. For example, using `--enable-auto-tool-choice` and `--tool-call-parser=hermes` to enable the model to select tools automatically and parse tool calls using model-specific formats.
-   Support custom chat templates for models that require specific formatting.
-   Enable prefix caching to speed up requests with repeated prompts using `--enable-prefix-caching`.

Meet operational needs
:   -   Configure trust settings for custom or private model sources using `--trust-remote-code`.
-   Control log volume for different operational scenarios by using endpoint-specific filtering or blanket suppression.
