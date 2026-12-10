---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Verify distributed tracing deployment {#verifying-distributed-tracing-llmd}

Verify that distributed tracing is working correctly by generating test inference traffic and viewing traces in Jaeger UI. Successful verification confirms that traces flow end-to-end from the inference components to Tempo storage.

## Prerequisites

-   You have deployed a Tempo instance for trace storage. For more information, see [Deploy a Tempo instance for trace storage](deploying-tempo-for-llmd-tracing.md).
-   You have configured distributed tracing for your `LLMInferenceService`, either by using the platform default or by setting `spec.tracing`, and the resource shows `READY=True`. For more information, see [Configure distributed tracing for LLMInferenceService](enabling-distributed-tracing-llminferenceservice.md).
-   The Jaeger user interface is accessible through a route or port forwarding.

## Procedure

1.  Send a test inference request to generate trace data:

    ```terminal
    $ SERVICE_URL=$(oc get llmisvc <llmisvc_name> -n <namespace> \
        -o jsonpath='{.status.url}')
    
    $ curl -X POST "${SERVICE_URL}/v1/chat/completions" \
        -H "Content-Type: application/json" \
        -d '{
          "model": "<model_name>",
          "messages": [{"role": "user", "content": "What is Kubernetes?"}],
          "max_tokens": 100
        }'
    ```

    where:

    -   `<llmisvc_name>`: Specifies the name of your tracing-enabled `LLMInferenceService` resource.
    -   `<namespace>`: Specifies the namespace where your `LLMInferenceService` is deployed.
    -   `<model_name>`: Specifies the model name as defined in your `LLMInferenceService` resource.

        !!! note
            If you configured trace sampling, send multiple requests to ensure at least one trace is captured. The number of requests needed is `1 / sample_rate`. For example, with a 5% sample rate, send at least 20 requests to see a trace in Jaeger UI.

2.  Access the Jaeger UI by using port forwarding:

    ```terminal
    $ oc port-forward -n tempo-system svc/tempo-tempo-llmd-jaegerui 16686:16686
    ```

3.  Open a web browser to [`http://localhost:16686`](http://localhost:16686).

4.  Search for traces:

    1.  In the **Service** dropdown, select the model server service or the EPP service. Look for service names such as `inference-server-decode` for the vLLM model server or `llm-d-epp` for the Endpoint Picker.

    2.  Set the **Lookback** time to **Last 15 minutes**.

    3.  Click **Find Traces**.

5.  Examine a trace to verify end-to-end spans:

    1.  Click a trace from the search results.

    2.  Verify the trace has the following spans:

        <div>

        -   Scheduler span showing request routing
        -   vLLM span showing model inference

        </div>
    3.  Check that all spans share the same Trace ID.

    4.  Verify span attributes include service names.

6.  Verify trace context propagation:

    1.  Expand each span in the trace view.

    2.  Verify parent-child relationships between spans.

    3.  Confirm span timing data is accurate.
