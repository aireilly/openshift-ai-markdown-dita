---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# OpenTelemetry performance considerations {#opentelemetry-performance-considerations}

To prevent capturing sensitive data and optimize guardrail performance, review performance considerations.

When enabling tracing in production environments, do the following steps:

-   Set `enable_content_capture: false` to prevent capturing potentially sensitive request and response content in traces.
-   Configure sampling rates in your OpenTelemetry collector to reduce trace volume for high-traffic services.
-   Monitor the performance impact of tracing on guardrail latency.
-   Use trace data to identify slow rails and optimize your configuration.

## Additional resources

-   [OpenTelemetry Python Instrumentation](https://opentelemetry.io/docs/languages/python/instrumentation/)
