---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# OpenTelemetry trace spans {#understanding-opentelemetry-trace-spans}

Review trace spans types that NeMo Guardrails produces.

NeMo Guardrails produces several types of trace spans:

HTTP request span
:   The root span representing the entire HTTP request to the `/v1/chat/completions` or `/v1/checks` endpoint.

Input rail spans
:   Child spans for each input rail flow executed, such as `detect sensitive data on input` or `self check input`.

LLM call spans
:   Spans representing calls to the configured LLM, including the model name, prompt tokens, and completion tokens.

Output rail spans
:   Child spans for each output rail flow executed, such as `detect sensitive data on output` or `self check output`.

Custom action spans
:   Spans for any custom Python actions defined in your configuration.
