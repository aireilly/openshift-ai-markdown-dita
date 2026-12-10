---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Configure observability for NeMo Guardrails with OpenTelemetry {#configuring-observability-for-nemo-guardrails-with-opentelemetry}

To monitor guardrail performance, troubleshoot issues, and analyze request flows, configure OpenTelemetry distributed tracing for NeMo Guardrails. OpenTelemetry integration provides detailed span information including HTTP attributes, timing data, and request/response metadata.

## Prerequisites

-   You have installed and logged in to Red Hat OpenShift AI.
-   You have deployed a model on the model-serving platform.
-   You have a distributed tracing backend deployed, such as Grafana Tempo with Jaeger Query UI.

OpenTelemetry provides a standardized way to collect distributed traces from your NeMo Guardrails service. When enabled, NeMo Guardrails emits trace spans that capture the following information:

-   Request processing time for each guardrail flow
-   LLM call latency and parameters
-   Input and output rail execution details
-   Custom action performance metrics

This visibility helps you identify performance bottlenecks, debug guardrail behavior, and optimize your configuration.

## Procedure

1.  Create a secret with your model configuration and tracing endpoint:

    ```terminal
    $ oc create secret generic nemo-otel-config \
      --from-literal=model-engine=openai \
      --from-literal=model-base-url=https://your-model-predictor.svc.cluster.local:8443/v1 \
      --from-literal=model-name=your-model-name \
      --from-literal=openai-api-key=$(oc create token nemo-guardrails-service-account --duration=336h) \
      --from-literal=tempo-endpoint=http://tempo.observability.svc.cluster.local:4317
    ```

    where:

    `model-engine`
    :   Specifies the engine type. For example, `openai` for vLLM-served models.

    `model-base-url`
    :   Specifies the internal service URL for your model predictor. This must end with `/v1`.

    `model-name`
    :   Specifies the name of your deployed model.

    `openai-api-key`
    :   Specifies the authentication token for accessing your model.

    `tempo-endpoint`
    :   Specifies the OpenTelemetry Protocol \(OTLP\) endpoint for your tracing backend.

2.  Create a `ConfigMap` with the NeMo Guardrails configuration that enables OpenTelemetry tracing:

    ```terminal
    $ cat <<EOF | oc apply -f -
    apiVersion: v1
    kind: ConfigMap
    metadata:
      name: nemo-otel-config
    data:
      config.yaml: |
        models:
          - type: main
            engine: \${MAIN_MODEL_ENGINE}
            model: \${MODEL_NAME}
            api_key_env_var: <model_api_key_env_var_name>
            parameters:
              base_url: \${MAIN_MODEL_BASE_URL}
    
        tracing:
          enabled: true
          span_format: opentelemetry
          enable_content_capture: true
          adapters:
            - name: OpenTelemetry
    
        rails:
          input:
            flows:
              - detect sensitive data on input
          output:
            flows:
              - detect sensitive data on output
          config:
            sensitive_data_detection:
              input:
                entities:
                  - PERSON
                  - EMAIL_ADDRESS
                  - PHONE_NUMBER
              output:
                entities:
                  - PERSON
                  - EMAIL_ADDRESS
                  - PHONE_NUMBER
      rails.co: |
        # Using built-in rails with tracing enabled
    EOF
    ```

    where:

    `tracing.enabled`
    :   Enables OpenTelemetry tracing.

    `tracing.span_format`
    :   Specifies the trace format. Set to `opentelemetry` for OTLP export.

    `tracing.enable_content_capture`
    :   When set to `true`, captures request and response content in trace spans. Set to `false` in production environments to avoid capturing sensitive data in traces.

    `tracing.adapters`
    :   Specifies the tracing backend adapter. Use `OpenTelemetry` for OTLP-compatible backends.

3.  Deploy the NeMo Guardrails service with OpenTelemetry configuration:

    ```terminal
    $ cat <<EOF | oc apply -f -
    apiVersion: trustyai.opendatahub.io/v1alpha1
    kind: NemoGuardrails
    metadata:
      name: nemo-otel
      annotations:
        security.opendatahub.io/enable-auth: 'true'
    spec:
      nemoConfigs:
        - name: nemo-otel-config
          configMaps:
            - nemo-otel-config
      env:
        - name: <main_model_engine>
          valueFrom:
            secretKeyRef:
              name: nemo-otel-config
              key: model-engine
        - name: <main_model_base_url>
          valueFrom:
            secretKeyRef:
              name: nemo-otel-config
              key: model-base-url
        - name: <model_name>
          valueFrom:
            secretKeyRef:
              name: nemo-otel-config
              key: model-name
        - name: <model_api_key>
          valueFrom:
            secretKeyRef:
              name: nemo-otel-config
              key: openai-api-key
        - name: OTEL_EXPORTER_OTLP_ENDPOINT
          valueFrom:
            secretKeyRef:
              name: nemo-otel-config
              key: tempo-endpoint
        - name: OTEL_SERVICE_NAME
          value: "nemo-guardrails"
        - name: OTEL_EXPORTER_OTLP_PROTOCOL
          value: "grpc"
        - name: OTEL_METRICS_EXPORTER
          value: "none"
    EOF
    ```

    where:

    `OTEL_EXPORTER_OTLP_ENDPOINT`
    :   Specifies the endpoint URL for the OpenTelemetry collector or tracing backend.

    `OTEL_SERVICE_NAME`
    :   Specifies the service name that appears in traces. This helps identify NeMo Guardrails spans in your tracing UI.

    `OTEL_EXPORTER_OTLP_PROTOCOL`
    :   Specifies the protocol for exporting traces. Use `grpc` for optimal performance with OTLP backends.

    `OTEL_METRICS_EXPORTER`
    :   Specifies the metrics exporter. Set to `none` to disable metrics export if you only need traces.

4.  Wait for the NeMo Guardrails deployment to be ready:

    ```terminal
    $ oc get nemoguardrails nemo-otel -w
    ```

    Wait until the `PHASE` column shows `Ready`:

    ```terminal
    NAME        PHASE   AGE
    nemo-otel   Ready   2m
    ```

    Press `Ctrl+C` to exit the watch command.


## Verification

1.  Send a test request to generate trace data:

    ```bash
    $ export GUARDRAILS_ROUTE=https://$(oc get routes/nemo-otel -o jsonpath='{.status.ingress[0].host}')
    
    $ curl -k -X POST $GUARDRAILS_ROUTE/v1/chat/completions \
      -H "Content-Type: application/json" \
      -H "Authorization: Bearer $(oc whoami -t)" \
      -d '{
        "model": "test",
        "messages": [
          {"role": "user", "content": "What is machine learning?"}
        ]
      }'
    ```

2.  Access your tracing UI to view the traces. For example, if you are using Jaeger Query UI:

    ```bash
    $ oc port-forward -n observability svc/jaeger-query 16686:16686
    ```

    Then open your browser to [`http://localhost:16686`](http://localhost:16686) and search for traces from the `nemo-guardrails` service.

3.  Each trace shows the complete request flow including the following information:
    -   Total request duration
    -   Time spent in input rails \(for example, sensitive data detection\)
    -   LLM call latency
    -   Time spent in output rails
    -   Individual span attributes including HTTP methods, status codes, and content \(if enabled\)
