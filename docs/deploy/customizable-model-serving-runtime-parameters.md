---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Customizable model serving runtime parameters {#customizable-model-serving-runtime-parameters}

You can modify the parameters of an existing model serving runtime to suit your deployment needs.

For more information about parameters for each of the supported serving runtimes, see the following table:

<table>
<thead>
<tr><th>Serving runtime</th><th>Resource</th></tr>
</thead>
<tbody>
<tr><td><p>NVIDIA Triton Inference Server</p></td><td><p><a href="https://docs.nvidia.com/deeplearning/triton-inference-server/user-guide/docs/tensorrtllm_backend/docs/model_config.html?#model-configuration">NVIDIA Triton Inference Server: Model Parameters</a></p></td></tr>
<tr><td><p>OpenVINO Model Server</p></td><td><p><a href="https://docs.openvino.ai/2024/openvino-workflow/model-server/ovms_docs_dynamic_input.html">OpenVINO Model Server Features: Dynamic Input Parameters</a></p></td></tr>
<tr><td><p>vLLM NVIDIA GPU ServingRuntime for KServe</p></td><td><p>vLLM: Engine Arguments OpenAI-Compatible Server</p></td></tr>
<tr><td><p>vLLM AMD GPU ServingRuntime for KServe</p></td><td><p>vLLM: Engine Arguments OpenAI-Compatible Server</p></td></tr>
<tr><td><p>vLLM Intel Gaudi Accelerator ServingRuntime for KServe</p></td><td><p>vLLM: Engine Arguments OpenAI-Compatible Server</p></td></tr>
<tr><td><p>vLLM Spyre ppc64le ServingRuntime for KServe</p></td><td><p><a href="https://docs.redhat.com/en/documentation/red_hat_ai_inference_server/latest/html/getting_started/inference-rhaiis-with-podman-spyre-power_getting-started#ibm-power-recommended-model-inference-settings_getting-started">Recommended model inference settings for IBM Power with IBM Spyre AI accelerators</a></p></td></tr>
</tbody>
</table>

## Additional resources

-   [Customizing the parameters of a deployed model serving runtime](customizing-parameters-serving-runtime.md)
