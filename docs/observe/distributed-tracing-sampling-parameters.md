---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Distributed tracing sampling parameters {#distributed-tracing-sampling-parameters}

OpenTelemetry sampling parameters control which traces an `LLMInferenceService` resource records and exports, enabling you to manage trace volume across Distributed Inference with llm-d components.

## `sampler` field {#_sampler_field .section}

<table>
<thead>
<tr><th>Sampler value</th><th>Description</th><th>Use case</th></tr>
</thead>
<tbody>
<tr><td><p><code>always_on</code></p></td><td><p>Samples 100% of traces.</p></td><td><p>Development, debugging, low-traffic environments.</p></td></tr>
<tr><td><p><code>always_off</code></p></td><td><p>Does not sample any traces.</p></td><td><p>Temporarily stop trace collection without removing the tracing configuration.</p></td></tr>
<tr><td><p><code>traceidratio</code></p></td><td><p>Samples based on trace ID hash (probabilistic).</p></td><td><p>Production environments requiring consistent sampling.</p></td></tr>
<tr><td><p><code>parentbased_always_on</code></p></td><td><p>Always samples if parent span is sampled, otherwise always samples.</p></td><td><p>Ensures complete traces when distributed tracing spans services.</p></td></tr>
<tr><td><p><code>parentbased_traceidratio</code></p></td><td><p>Always samples if parent span is sampled, otherwise uses traceidratio.</p></td><td><p>Production environments with consistent sampling across services.</p></td></tr>
</tbody>
</table>

Use `parentbased_traceidratio` for production Distributed Inference with llm-d deployments to ensure consistent sampling decisions across scheduler and vLLM components.

## `samplerArg` field {#_samplerarg_field .section}

For `traceidratio` and `parentbased_traceidratio` samplers:

<table>
<thead>
<tr><th>Value</th><th>Sampling rate</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p><code>1.0</code></p></td><td><p>100%</p></td><td><p>Samples all traces.</p></td></tr>
<tr><td><p><code>0.5</code></p></td><td><p>50%</p></td><td><p>Samples approximately 1 in 2 traces.</p></td></tr>
<tr><td><p><code>0.1</code></p></td><td><p>10%</p></td><td><p>Samples approximately 1 in 10 traces.</p></td></tr>
<tr><td><p><code>0.01</code></p></td><td><p>1%</p></td><td><p>Samples approximately 1 in 100 traces.</p></td></tr>
<tr><td><p><code>0.001</code></p></td><td><p>0.1%</p></td><td><p>Samples approximately 1 in 1,000 traces.</p></td></tr>
<tr><td><p><code>0.0</code></p></td><td><p>0%</p></td><td><p>Does not sample any traces.</p></td></tr>
</tbody>
</table>

Format: Decimal value between `0.0` and `1.0` \(inclusive\).

## Configuration example {#_configuration_example .section}

The following example configures a 5% parent-based sampling rate in the `spec.tracing` section of an `LLMInferenceService` custom resource:

```yaml
spec:
  tracing:
    sampler: "parentbased_traceidratio"
    samplerArg: "0.05"
```

## Additional resources

-   [Configure distributed tracing sampling rates](configuring-distributed-tracing-sampling.md)
-   [Distributed tracing sampling strategies](distributed-tracing-sampling-strategies.md)
-   [OpenTelemetry sampling specification](https://opentelemetry.io/docs/specs/otel/trace/sdk/#sampler)
