---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Monitor NeMo Guardrails performance {#monitor-nemo-guardrails-performance}

Gain visibility into guardrail execution by configuring OpenTelemetry distributed tracing, so you can identify performance bottlenecks and debug guardrail behavior.

Guardrails add processing layers between user requests and model responses: input rails evaluate incoming messages, LLM calls generate responses, and output rails filter results. Without tracing, it is difficult to determine where latency is introduced, which rails are slow, or why a request was blocked or modified.

OpenTelemetry distributed tracing captures span-level timing and metadata for each stage of the guardrail pipeline, so you can pinpoint exactly where time is spent and what decisions each rail made.

## How OpenShift AI supports guardrail performance monitoring {#_how_openshift_ai_supports_guardrail_performance_monitoring .section}

NeMo Guardrails integrates with OpenTelemetry to generate trace spans for HTTP requests, input and output rail execution, LLM calls, and custom actions. You configure tracing through the `NemoGuardrails` custom resource \(CR\) and export traces to your existing monitoring backend.

To monitor NeMo Guardrails performance:

-   Configure OpenTelemetry distributed tracing in the `NemoGuardrails` CR to export traces to your tracing backend.
-   Review the trace span types that NeMo Guardrails produces to understand how request processing maps to span hierarchy.
-   Apply performance considerations for production environments, including disabling content capture and configuring sampling rates.
