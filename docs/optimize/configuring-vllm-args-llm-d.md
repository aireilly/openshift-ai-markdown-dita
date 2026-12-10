---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Configure vLLM arguments for llm-d deployments {#configuring-vllm-args-llm-d}

You can configure vLLM runtime arguments to optimize inference performance by using the `VLLM_ADDITIONAL_ARGS` environment variable to control memory allocation, request handling, and model behavior without redeploying or rebuilding containers.

## Prerequisites

-   You have OpenShift AI 3.4 EA2 or later installed.
-   You have deployed a model using Distributed Inference with llm-d for distributed inference or single-GPU deployments.
-   You have stored a model in S3, a persistent volume claim \(PVC\), an OCI container registry, downloaded to hostPath storage in your Kubernetes cluster, or Hugging Face.
-   You have access to the OpenShift CLI \(`oc`\) or the OpenShift web console.

## Procedure

1.  Identify the vLLM arguments you want to configure. For the complete argument reference, see [Red Hat AI Inference Server vLLM Server Arguments](https://docs.redhat.com/en/documentation/red_hat_ai_inference_server/3.4/html/vllm_server_arguments/key-server-arguments-server-arguments).

2.  Create or edit the `LLMInferenceService` custom resource to include the `VLLM_ADDITIONAL_ARGS` environment variable under `spec.template.containers` for the container named `main`.

    Example vLLM argument configuration:

    ```yaml
    apiVersion: serving.kserve.io/v1alpha2
    kind: LLMInferenceService
    metadata:
      name: my-vllm-service
      namespace: <my_namespace>
    spec:
      replicas: 2
      model:
        uri: hf://RedHatAI/Qwen3-8B-FP8-dynamic
        name: RedHatAI/Qwen3-8B-FP8-dynamic
      router:
        route: {}
        gateway: {}
        scheduler: {}
      template:
        containers:
        - name: main
          env:
          - name: VLLM_ADDITIONAL_ARGS
            value: "--max-model-len=10000"
          resources:
            limits:
              cpu: '4'
              memory: 32Gi
              nvidia.com/gpu: "1"
            requests:
              cpu: '2'
              memory: 16Gi
              nvidia.com/gpu: "1"
    ```

    where:

    `--max-model-len=10000`
    :   Limits the combined prompt and output length to 10,000 tokens. If you do not specify this option, vLLM derives the maximum context length from the model configuration. Set a lower value when the model’s full context length is not required or cannot be accommodated by the available KV cache capacity. This value also affects memory and runtime structures that vLLM configures when initializing the model.

    !!! note
        The arguments that you specify in `VLLM_ADDITIONAL_ARGS` are merged with the default arguments provided by the system. If you specify the same argument as a default, your value takes precedence. You can override specific defaults without affecting other default arguments. To specify multiple arguments, use the YAML folded block scalar `>-` with each argument on its own line.

    You can also use `VLLM_ADDITIONAL_ARGS` to enable tool calling for models that support it. Add `--enable-auto-tool-choice` and `--tool-call-parser=<parser>` to the environment variable value to configure tool calling on the vLLM runtime.

3.  Apply the custom resource.

    ```terminal
    $ oc apply -f llminferenceservice.yaml -n <my_namespace>
    ```

    Example output:

    ```terminal
    llminferenceservice.serving.kserve.io/my-vllm-service configured
    ```

    If you are creating a new resource, the output shows `created` instead of `configured`.


## Verification

1.  Wait for the `LLMInferenceService` to become ready. This might take several minutes while the model downloads and loads.

    ```terminal
    $ oc get llminferenceservice my-vllm-service -n <my_namespace> -w
    ```

    Wait until the `READY` column shows `True` before proceeding.

2.  Verify that the arguments are applied correctly.

    1.  Check that the `LLMInferenceService` is running:

    ```terminal
    $ oc get llminferenceservice my-vllm-service -n <my_namespace>
    ```

    Example output:

    ```terminal
    NAME               READY   AGE
    my-vllm-service    True    5m
    ```

    The READY column shows `True`.

    1.  Verify your custom arguments appear in the pod specification:

        Get the pod name:

        ```terminal
        $ oc get pods -n <my_namespace> -l app.kubernetes.io/name=my-vllm-service
        ```

        Inspect the environment variables:

        ```terminal
        $ oc describe pod <pod_name> -n <my_namespace> | grep -A 1 "VLLM_ADDITIONAL_ARGS"
        ```

        Example output:

        ```terminal
            VLLM_ADDITIONAL_ARGS:  --max-model-len=10000
        ```

        Your custom arguments should appear in the `VLLM_ADDITIONAL_ARGS` value.

    2.  Test that inference requests work with your configured arguments:

        Get the route URL:

        ```terminal
        $ ROUTE_URL=$(oc get llmisvc -n <my_namespace> my-vllm-service -o jsonpath='{.status.url}')
        ```

        Send a test request:

        ```terminal
        $ curl -X POST "${ROUTE_URL}/v1/completions" \
          -H "Content-Type: application/json" \
          -H "Authorization: Bearer $(oc whoami -t)" \
          -d '{
            "model": "RedHatAI/Qwen3-8B-FP8-dynamic",
            "prompt": "Explain what Red Hat OpenShift AI is in one sentence.",
            "max_tokens": 100
          }'
        ```

        A successful response confirms that your vLLM service is running with the configured arguments.


## Additional resources

-   [Red Hat AI Inference vLLM Server Arguments](https://docs.redhat.com/en/documentation/red_hat_ai_inference_server/latest/html/vllm_server_arguments/key-server-arguments-server-arguments)
-   [Using custom chat templates with models](https://docs.redhat.com/en/documentation/red_hat_ai_inference_server/latest/html/extending_red_hat_ai_inference_server_with_tool_calling_capabilities/tools-using-custom-chat-templates-with-models_tool-calling)
