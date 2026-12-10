---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# How tracing works in the playground {#how-tracing-works-in-the-playground}

You can enable distributed tracing in the Gen AI Studio playground to observe how each chat message flows through the inference pipeline. Tracing helps you diagnose slow responses, identify guardrail blocks, and understand the processing path of your model interactions without leaving the playground.

!!! important
    Playground tracing is a Technology Preview feature only. Technology Preview features are not supported with Red Hat production service level agreements \(SLAs\) and might not be functionally complete. Red Hat does not recommend using them in production. These features provide early access to upcoming product features, enabling customers to test functionality and provide feedback during the development process.

Playground tracing uses OpenTelemetry instrumentation to capture traces for each chat request. When tracing is enabled, the dashboard server and the inference server each produce spans that record timing, inputs, and outputs for their part of the request. These spans are routed through an OpenTelemetry Collector and stored in MLflow for visualization.

The **Configure playground** dialog displays an **Enable tracing** toggle when your cluster administrator has configured the platform observability stack and enabled the `genAiTracing` feature flag. Tracing is opt-in and scoped to the current playground session. If you do not enable tracing, no trace data is collected and the playground behaves as it does without tracing configured.

After you enable tracing and send a chat message, each assistant response displays inline performance metrics in a collapsible section. These metrics include response latency, total tokens, and time to first token for streaming responses.

Each traced response also includes a **View trace** button. Click this button to open the trace in MLflow in a new browser tab, where you can inspect the full call tree, view span inputs and outputs, and analyze the timeline for latency diagnosis.

A new tracing session is initialized when you refresh your browser or start a new session. Traces from the earlier session are not correlated with new traces, but remain accessible in MLflow.

## Additional resources

-   [Technology Preview Features Support Scope](https://access.redhat.com/support/offerings/techpreview/)
-   [Analyze traces for playground responses](analyzing-traces-for-playground-responses.md)
-   [Inline chat metrics](inline-chat-metrics.md)
