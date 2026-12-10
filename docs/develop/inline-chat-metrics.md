---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Inline chat metrics {#inline-chat-metrics}

When tracing is enabled in the Gen AI Studio playground, each assistant response displays inline performance metrics. You can use these metrics to compare latency and throughput across models and to identify performance changes when you adjust playground settings.

!!! important
    Playground tracing is a Technology Preview feature only. Technology Preview features are not supported with Red Hat production service level agreements \(SLAs\) and might not be functionally complete. Red Hat does not recommend using them in production. These features provide early access to upcoming product features, enabling customers to test functionality and provide feedback during the development process.

    For more information about the support scope of Red Hat Technology Preview features, see [Technology Preview Features Support Scope](https://access.redhat.com/support/offerings/techpreview/).

Metrics appear beneath each response in a collapsible section after the response is complete. Click **Show metrics** to expand the section and view the metric values for the completed response.

The following table describes the metrics that appear beneath each assistant response when tracing is enabled.

**Inline chat metrics**

<table>
<thead>
<tr><th>Metric</th><th>Label</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p>Response latency</p></td><td><p>Duration in milliseconds or seconds</p></td><td><p>The total time from when the chat request is sent to when the complete response is received. Values under 1 second are displayed in milliseconds. Values of 1 second or more are displayed in seconds with two decimal places.</p></td></tr>
<tr><td><p>Total tokens</p></td><td><p>Tokens: <i>n</i></p></td><td><p>The combined count of input tokens and output tokens for the response. This metric is displayed only when the inference server returns token usage data. If the model or serving runtime does not report token counts, this metric is not displayed. Token cost estimation is not available. Inline metrics display token counts but do not provide cost calculations.</p></td></tr>
<tr><td><p>Time to first token (TTFT)</p></td><td><p>TTFT: duration</p></td><td><p>The time from when the dashboard server sends the inference request to the inference server to when it receives the first token of the response. This metric is displayed only for streaming responses. TTFT is measured server-side. The value includes model processing time and server-to-inference-server network latency, but does not include browser-to-server network latency.</p></td></tr>
</tbody>
</table>
