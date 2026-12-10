---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Configure targeted vLLM endpoint log filtering {#configure-vllm-endpoint-log-filtering}

You can customize the list of endpoints filtered from vLLM access logs to balance log volume with observability needs. By default, Red Hat OpenShift AI <ph conref="../shared/variables.dita#variables/product-version"/> filters `/health`, `/metrics`, and `/ping` endpoints while logging all other requests. You can override this default by specifying your own endpoint list in the `LLMInferenceService` custom resource. Your custom list replaces the default entirely, so include all endpoints you want filtered.

## Prerequisites

-   You have vLLM version 0.16 or later installed
-   You have installed Red Hat OpenShift AI 3.5 or later
-   You have a running `LLMInferenceService` deployment
-   You have access to the OpenShift CLI \(`oc`\) or the OpenShift web console

## About this task

The `--disable-access-log-for-endpoints` flag uses exact path matching: `/metrics` matches `/metrics` but not `/metrics/prometheus`. Use a comma-separated list for multiple endpoints with no spaces \(for example, `/health,/metrics,/ping`\).

## Procedure

1.  Edit your `LLMInferenceService` custom resource:

    ```terminal
    $ oc edit llminferenceservice <service_name> -n <namespace>
    ```

    Replace `<service_name>` with the name of your `LLMInferenceService` and `<namespace>` with the namespace where the `LLMInferenceService` is deployed.

2.  In the editor, navigate to the `spec.template.containers` section.

3.  Locate the container named `main`.

4.  Add the `--disable-access-log-for-endpoints` flag to the `args` list with your custom endpoint list:

    !!! note
        The default filtering behavior is applied automatically by the platform template and does not appear in the `LLMInferenceService` custom resource. When you add the flag to your `args` list, your custom list overrides the platform default.

    To use the same endpoint list as the platform default \(filtering health checks and metrics\):

    ```yaml
    apiVersion: serving.kserve.io/v1alpha2
    kind: LLMInferenceService
    metadata:
      name: my-vllm-service
      namespace: <namespace>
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
          args:
          - --disable-access-log-for-endpoints=/health,/metrics,/ping
          - --max-model-len=10000
          - --gpu-memory-utilization=0.9
    ```

    To filter additional endpoints such as `/readyz` and `/livez`, include them in your custom list along with the default endpoints:

    ```yaml
    ...
        containers:
        - name: main
          args:
          - --disable-access-log-for-endpoints=/health,/metrics,/ping,/readyz,/livez
          - --max-model-len=10000
          - --gpu-memory-utilization=0.9
    ...
    ```

    To reduce filtering and see logs for the `/ping` endpoint, specify only the endpoints you want filtered:

    ```yaml
    ...
        containers:
        - name: main
          args:
          - --disable-access-log-for-endpoints=/health,/metrics
          - --max-model-len=10000
          - --gpu-memory-utilization=0.9
    ...
    ```

5.  Save and close the editor.

    The `LLMInferenceService` controller automatically applies the updated configuration and restarts the affected pods.


## Verification

1.  Verify that the `LLMInferenceService` is running:

    ```terminal
    $ oc get llminferenceservice <service_name> -n <namespace>
    ```

    The output shows the service status:

    ```terminal
    NAME              READY   AGE
    my-vllm-service   True    5m
    ```

2.  View the pod logs to confirm that health check and metrics requests are not logged:

    ```terminal
    $ oc logs <pod_name> -n <namespace> | grep "/metrics"
    ```

    Replace `<pod_name>` with the name of one of the vLLM pods.

    The output should be empty, confirming that `/metrics` requests are filtered.

3.  Make a test inference request to the `/v1/completions` endpoint.
4.  View the pod logs again to verify that the inference request was logged:

    ```terminal
    $ oc logs <pod-name> -n <namespace> | grep "/v1/completions"
    ```

    The output shows the inference request:

    ```terminal
    INFO:     172.30.45.2:54325 - "POST /v1/completions HTTP/1.1" 200 OK
    ```

    The IP addresses shown are internal pod network addresses and will vary by deployment.

5.  Confirm that only actual API usage is logged while health checks are filtered.

## Additional resources

-   [Understanding vLLM uvicorn access logs](vllm-uvicorn-access-logs.md)
-   [Configuring vLLM arguments for llm-d](configuring-vllm-args-llm-d.md)
-   [vLLM serve CLI reference](https://docs.vllm.ai/en/latest/cli/serve/)
-   [vLLM logging configuration](https://docs.vllm.ai/en/stable/examples/features/logging_configuration/)
