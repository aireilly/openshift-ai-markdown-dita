---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Distributed tracing sampling strategies {#distributed-tracing-sampling-strategies}

OpenTelemetry sampling strategies control what percentage of traces are captured and stored. Choosing the right sampling approach balances observability coverage with performance overhead and storage costs.

Understanding sampling strategies helps you configure appropriate trace capture rates for development and production environments.

## Why sample traces {#_why_sample_traces .section}

Sampling reduces the volume of trace data without completely disabling observability:

Performance impact
:   Capturing every trace adds CPU overhead for span creation, serialization, and network export. Sampling reduces this overhead proportionally.

Storage costs
:   Storing all traces in high-traffic environments requires significant object storage capacity. Sampling reduces storage requirements and costs.

Network overhead
:   Exporting traces to the OpenTelemetry Collector consumes network bandwidth. Sampling reduces outbound traffic from inference pods.

Query performance
:   Searching through millions of traces degrades Jaeger UI responsiveness. Sampling keeps trace volume within manageable limits.

## Sampling strategies {#_sampling_strategies .section}

OpenTelemetry supports multiple sampling strategies, each suited to different use cases.

**Always-on sampling**

Always-on sampling captures 100% of traces.

Use case
:   Development, debugging, and low-traffic environments where complete observability is required.

Performance impact
:   High storage and network overhead. All inference requests generate trace data. For low request volumes, the performance overhead might be acceptable.

Configuration
:   ```yaml
tracing:
  sampler: parentbased_always_on
```

**Probabilistic sampling**

Probabilistic sampling captures a configurable percentage of traces based on trace ID hash.

Use case
:   Production environments with moderate traffic where statistical sampling provides sufficient coverage.

Sampling rate
:   Configured as a decimal between 0.0 and 1.0. For example, `0.1` means 10% of traces are sampled.

Consistent sampling
:   The same trace ID always produces the same sampling decision, ensuring complete traces \(not partial\).

Configuration
:   ```yaml
tracing:
  sampler: "parentbased_traceidratio"
  samplerArg: "0.1"
```

**Parent-based sampling**

Parent-based samplers make sampling decisions based on whether the parent span was sampled:

`parentbased_always_on`
:   If the parent span was sampled, this span is sampled. If there is no parent span, the trace is always sampled.

`parentbased_always_off`
:   If the parent span was sampled, this span is sampled. If there is no parent span, the trace is not sampled.

`parentbased_traceidratio`
:   If the parent span was sampled, this span is sampled. If there is no parent span, probabilistic sampling is used based on trace ID.

This ensures trace completeness across distributed components.

## Coordinating sampling across components {#_coordinating_sampling_across_components .section}

Both the inference scheduler and vLLM should use the same sampling strategy and rate to ensure trace completeness:

```yaml
spec:
  tracing:
    sampler: "parentbased_traceidratio"
    samplerArg: "0.05"
```

Mismatched sampling rates can result in incomplete traces where some spans are missing.

## Additional resources

-   [Configure distributed tracing sampling rates](configuring-distributed-tracing-sampling.md)
-   [Distributed tracing sampling parameters](distributed-tracing-sampling-parameters.md)
