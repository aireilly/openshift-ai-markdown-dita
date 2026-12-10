---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Enable vLLM uvicorn access logs {#enable-vllm-uvicorn-access-logs}

You can enable vLLM uvicorn access logs for all endpoints, including health checks and metrics, to debug infrastructure issues and troubleshoot Kubernetes probe behavior. Inference request logs are visible by default through targeted endpoint filtering. This procedure demonstrates how you can enable the additional health check and metrics logs that are suppressed by default.

## Prerequisites

-   You have installed the OpenShift CLI \(`oc`\).
-   You have logged in as a user with `cluster-admin` privileges.
-   You have deployed an `LLMInferenceService` custom resource.
-   You know which vLLM version your deployment uses.

## About this task

!!! note
    For vLLM 0.16 or later, the platform template applies targeted filtering with the `--disable-access-log-for-endpoints` flag. For vLLM versions below 0.16, the platform template reverts to blanket suppression with the `--disable-uvicorn-access-log` flag.

## Procedure

1.  Determine which vLLM version your deployment uses.

    !!! tip
        The vLLM version is displayed in the pod startup logs as follows:

        ```
        [access-log-detect] vllm version='<version>'
        [access-log-detect] selected ACCESS_LOG_ARGS='<flags>'
        ```

        The version is also shown as a label in the OpenShift AI under the **Deployment resource**.

2.  For vLLM 0.16 or later, add the `--disable-access-log-for-endpoints` flag with an empty value:

    1.  Edit the `LLMInferenceService` custom resource:

        ```terminal
        $ oc edit llminferenceservice <service_name> -n <namespace>
        ```

    2.  In the editor, navigate to `spec.template.containers` and find the container named `main`.
    3.  Add the `--disable-access-log-for-endpoints=` flag with an empty value to the `args` list:

        ```yaml
        spec:
          template:
            containers:
            - name: main
              args:
              - --disable-access-log-for-endpoints=
              - --max-model-len=10000
              - --gpu-memory-utilization=0.9
        ```

        The empty value disables endpoint filtering entirely, causing all endpoints to be logged.

    4.  Save and close the editor.

        The `LLMInferenceService` controller automatically applies the updated configuration and restarts the affected pods.

3.  For vLLM versions below 0.16, add the `--no-disable-uvicorn-access-log` flag:

    !!! note
        This applies only to deployments using custom vLLM images below version 0.16. All shipped Red Hat OpenShift AI <ph conref="../shared/variables.dita#variables/product-version"/> images use vLLM 0.19.1 or later.

    1.  Edit the `LLMInferenceService` custom resource:

        ```terminal
        $ oc edit llminferenceservice <service_name> -n <namespace>
        ```

    2.  In the editor, navigate to `spec.template.containers` and find the container named `main`.
    3.  Add the `--no-disable-uvicorn-access-log` flag to the `args` list:

        ```yaml
        spec:
          template:
            containers:
            - name: main
              args:
              - --no-disable-uvicorn-access-log
              - --max-model-len=10000
              - --gpu-memory-utilization=0.9
        ```

    4.  Save and close the editor.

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

2.  View the pod logs to confirm that health check and metrics access log entries appear:

    ```terminal
    $ oc logs <pod_name> -n <namespace> | grep -E "/(health|metrics|ping)"
    ```

    Replace `<pod_name>` with the name of one of the vLLM pods.

    The output shows HTTP access log entries for health checks and metrics:

    ```terminal
    INFO:     172.30.45.2:54321 - "GET /metrics HTTP/1.1" 200 OK
    INFO:     172.30.45.2:54322 - "GET /health HTTP/1.1" 200 OK
    INFO:     172.30.45.2:54323 - "GET /ping HTTP/1.1" 200 OK
    ```

    The IP addresses shown are internal pod network addresses and will vary by deployment.

3.  Verify that inference request logs also appear:

    ```terminal
    $ oc logs <pod_name> -n <namespace> | grep "/v1/completions"
    ```

    The output shows inference request access log entries:

    ```terminal
    INFO:     172.30.45.2:54324 - "POST /v1/completions HTTP/1.1" 200 OK
    ```

4.  Confirm that all endpoint types are now logged.
