---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Troubleshoot distributed tracing errors {#troubleshooting-distributed-tracing-llmd}

Diagnose and resolve common issues with distributed tracing for Distributed Inference with llm-d deployments. This reference covers the most frequently encountered problems and their solutions.

## No traces appearing in Jaeger UI {#_no_traces_appearing_in_jaeger_ui .section}

**Symptoms**:

-   Inference requests succeed but no traces appear in Jaeger UI
-   Jaeger UI shows no services or traces

**Diagnosis**:

1.  Check Tempo logs for receiver errors:

    ```terminal
    $ oc logs -n tempo-system -l app.kubernetes.io/name=tempo-monolithic | grep -i error
    ```

2.  Verify the `spec.tracing` configuration:

    ```terminal
    $ oc get llmisvc traced-llm-inference -n llm-inference -o yaml | grep -A 4 tracing:
    ```

3.  Check network connectivity from vLLM to Tempo:

    ```terminal
    $ oc exec -n llm-inference <vllm-pod> -- \
        curl -v http://tempo-tracing:4317
    ```


**Resolution**:

-   If the `spec.tracing` configuration is missing, update the LLMInferenceService custom resource with the correct tracing parameters.
-   If network connectivity fails, check NetworkPolicy resources and ensure Tempo is running.
