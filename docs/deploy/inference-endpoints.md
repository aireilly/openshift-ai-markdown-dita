---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Inference endpoints {#inference-endpoints}

These examples show how to use inference endpoints to query the model.

!!! note
    If you enabled token authentication when deploying the model, add the `Authorization` header and specify a token value.

## Caikit TGIS ServingRuntime for KServe {#_caikit_tgis_servingruntime_for_kserve .section}

-   `:443/api/v1/task/text-generation`
-   `:443/api/v1/task/server-streaming-text-generation`

Example command:

\+

```
curl --json '{"model_id": "<model_name__>", "inputs": "<text>"}' https://<inference_endpoint_url>:443/api/v1/task/server-streaming-text-generation -H 'Authorization: Bearer <token>'
```

## OpenVINO Model Server {#_openvino_model_server .section}

-   `/v2/models/<model-name>/infer`

Example command:

\+

```
curl -ks <inference_endpoint_url>/v2/models/<model_name>/infer -d '{ "model_name": "<model_name>", "inputs": [{ "name": "<name_of_model_input>", "shape": [<shape>], "datatype": "<data_type>", "data": [<data>] }]}' -H 'Authorization: Bearer <token>'
```

## vLLM NVIDIA GPU ServingRuntime for KServe {#_vllm_nvidia_gpu_servingruntime_for_kserve .section}

-   `:443/version`
-   `:443/docs`
-   `:443/v1/models`
-   `:443/v1/chat/completions`
-   `:443/v1/completions`
-   `:443/v1/embeddings`
-   `:443/tokenize`
-   `:443/detokenize`

    !!! note
        -   The vLLM runtime is compatible with the OpenAI REST API.
        -   To use the embeddings inference endpoint in vLLM, you must use an embeddings model that the vLLM supports. You cannot use the embeddings endpoint with generative models. For more information, see [Supported embeddings models in vLLM](https://github.com/vllm-project/vllm/pull/3734).
        -   As of vLLM v0.5.5, you must provide a chat template while querying a model using the `/v1/chat/completions` endpoint. If your model does not include a predefined chat template, you can use the `chat-template` command-line parameter to specify a chat template in your custom vLLM runtime, as shown in the example. Replace `<CHAT_TEMPLATE>` with the path to your template.

            ```
            containers:
              - args:
                  - --chat-template=<CHAT_TEMPLATE>
            ```

            You can use the chat templates that are available as `.jinja` files [here](https://github.com/opendatahub-io/vllm/tree/main/examples) or with the vLLM image under `/opt/app-root/template`. For more information, see [Chat templates](https://huggingface.co/docs/transformers/main/chat_templating).

    As indicated by the paths shown, the model serving platform uses the HTTPS port of your OpenShift router \(usually port 443\) to serve external API requests.

    Example command:

    ```
    curl -v https://<inference_endpoint_url>:443/v1/chat/completions -H "Content-Type: application/json" -d '{ "messages": [{ "role": "<role>", "content": "<content>" }] -H 'Authorization: Bearer <token>'
    ```


## vLLM Intel Gaudi Accelerator ServingRuntime for KServe {#_vllm_intel_gaudi_accelerator_servingruntime_for_kserve .section}

See [vLLM NVIDIA GPU ServingRuntime for KServe](inference-endpoints.md#inference-endpoints/_vllm_nvidia_gpu_servingruntime_for_kserve).

## vLLM AMD GPU ServingRuntime for KServe {#_vllm_amd_gpu_servingruntime_for_kserve .section}

See [vLLM NVIDIA GPU ServingRuntime for KServe](inference-endpoints.md#inference-endpoints/_vllm_nvidia_gpu_servingruntime_for_kserve).

## vLLM Spyre AI Accelerator ServingRuntime for KServe {#_vllm_spyre_ai_accelerator_servingruntime_for_kserve .section}

!!! important
    Support for IBM Spyre AI Accelerators on x86 is currently available in Red Hat OpenShift AI <ph conref="../shared/variables.dita#variables/product-version"/> as a Technology Preview feature. Technology Preview features are not supported with Red Hat production service level agreements \(SLAs\) and might not be functionally complete. Red Hat does not recommend using them in production. These features provide early access to upcoming product features, enabling customers to test functionality and provide feedback during the development process.

    For more information about the support scope of Red Hat Technology Preview features, see [Technology Preview Features Support Scope](https://access.redhat.com/support/offerings/techpreview/).

You can serve models with IBM Spyre AI accelerators on x86 by using the **vLLM Spyre AI Accelerator ServingRuntime for KServe** runtime. To use the runtime, you must install the Spyre Operator and configure a hardware profile. For more information, see [Spyre operator image](https://catalog.redhat.com/en/software/containers/ibm-aiu/spyre-operator/688a1121575e62c686a471d4) and [Working with hardware profiles](https://docs.redhat.com/en/documentation/red_hat_openshift_ai_self-managed/3.5/html/working_with_accelerators/working-with-hardware-profiles_accelerators).

## vLLM Spyre s390x ServingRuntime for KServe {#_vllm_spyre_s390x_servingruntime_for_kserve .section}

You can serve models with IBM Spyre AI accelerators on IBM Z \(s390x architecture\) by using the **vLLM Spyre s390x ServingRuntime for KServe** runtime. To use the runtime, you must install the Spyre Operator and configure a hardware profile. For more information, see [Spyre operator image](https://catalog.redhat.com/en/software/containers/ibm-aiu/spyre-operator/688a1121575e62c686a471d4) and [Working with hardware profiles](https://docs.redhat.com/en/documentation/red_hat_openshift_ai_self-managed/3.5/html/working_with_accelerators/working-with-hardware-profiles_accelerators).

## vLLM Spyre ppc64le ServingRuntime for KServe {#_vllm_spyre_ppc64le_servingruntime_for_kserve .section}

You can serve models with IBM Spyre AI accelerators on IBM Power \(ppc64le architecture\) by using the **vLLM Spyre ppc64le ServingRuntime for KServe** runtime. To use the runtime, you must install the Spyre Operator and configure a hardware profile. For more information, see [Spyre operator image](https://catalog.redhat.com/en/software/containers/ibm-aiu/spyre-operator/688a1121575e62c686a471d4) and [Working with hardware profiles](https://docs.redhat.com/en/documentation/red_hat_openshift_ai_self-managed/3.5/html/working_with_accelerators/working-with-hardware-profiles_accelerators).

## NVIDIA Triton Inference Server {#_nvidia_triton_inference_server .section}

REST endpoints:

-   `v2/models/[/versions/<model_version>]/infer`
-   `v2/models/<model_name>[/versions/<model_version>]`
-   `v2/health/ready`
-   `v2/health/live`
-   `v2/models/<model_name>[/versions/]/ready`
-   `v2`

\+ Example command:

\+

```
curl -ks <inference_endpoint_url>/v2/models/<model_name>/infer -d '{ "model_name": "<model_name>", "inputs": [{ "name": "<name_of_model_input>", "shape": [<shape>], "datatype": "<data_type>", "data": [<data>] }]}' -H 'Authorization: Bearer <token>'
```

gRPC endpoints: \* `:443 inference.GRPCInferenceService/ModelInfer` \* `:443 inference.GRPCInferenceService/ModelReady` \* `:443 inference.GRPCInferenceService/ModelMetadata` \* `:443 inference.GRPCInferenceService/ServerReady` \* `:443 inference.GRPCInferenceService/ServerLive` \* `:443 inference.GRPCInferenceService/ServerMetadata`

Example command:

\+

```
grpcurl -cacert ./openshift_ca_istio_knative.crt -proto ./grpc_predict_v2.proto -d @ -H "Authorization: Bearer <token>" <inference_endpoint_url>:443 inference.GRPCInferenceService/ModelMetadata
```

## MLServer ServingRuntime for KServe {#_mlserver_servingruntime_for_kserve .section}

!!! important
    MLServer ServingRuntime for KServe is currently available in Red Hat OpenShift AI as a Technology Preview feature. Technology Preview features are not supported with Red Hat production service level agreements \(SLAs\) and might not be functionally complete. Red Hat does not recommend using them in production. These features provide early access to upcoming product features, enabling customers to test functionality and provide feedback during the development process.

    For more information about the support scope of Red Hat Technology Preview features, see [Technology Preview Features Support Scope](https://access.redhat.com/support/offerings/techpreview/).

!!! note
    HTTP requests to the MLServer ServingRuntime for KServe require the `Content-Type: application/json` header.

REST endpoints: \* `/v2` \* `/v2/health/live` \* `/v2/health/ready` \* `/v2/models/{model_name}` \* `/v2/models/{model_name}/infer` \* `/v2/models/{model_name}/ready`

Example command:

\+

```terminal
curl -ks <inference_endpoint_url>/v2/models/<model_name>/infer -H "Content-Type: application/json" -d '{ "inputs": [{ "name": "<name_of_model_input>", "shape": [<shape>], "datatype": "<data_type>", "data": [<data>] }]}' -H 'Authorization: Bearer <token>'
```

For detailed configuration guidance, see [Deploying models by using the MLServer runtime](deploying-models-using-mlserver-runtime.md).

## Additional resources

-   [Caikit API documentation](https://caikit.readthedocs.io/en/latest/autoapi/caikit/index.html)
-   [OpenVINO KServe-compatible REST API documentation](https://docs.openvino.ai/2023.3/ovms_docs_rest_api_kfs.html)
-   [OpenAI API documentation](https://platform.openai.com/docs/api-reference/introduction)
-   [Open Inference Protocol](https://kserve.github.io/archive/0.11/modelserving/data_plane/v2_protocol/)
-   [Supported model-serving runtimes](supported-model-serving-runtimes.md)
