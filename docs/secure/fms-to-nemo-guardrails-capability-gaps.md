---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# FMS Guardrails to NeMo Guardrails capability gaps {#fms-to-nemo-guardrails-capability-gaps}

Review the FMS Guardrails capabilities that do not have direct equivalents in NeMo Guardrails. Use this reference to identify features that require workarounds or alternative approaches before you migrate.

Not every FMS Guardrails capability has a one-to-one equivalent in NeMo Guardrails. The following table documents known gaps and provides guidance on workarounds where available. For a complete mapping of capabilities that do have equivalents, see [Architectural differences between FMS and NeMo Guardrails](migrating-from-fms-to-nemo-guardrails-overview.md).

**FMS Guardrails capability gaps**

<table>
<thead>
<tr><th>FMS capability</th><th>NeMo status</th><th>Description and workaround</th></tr>
</thead>
<tbody>
<tr><td><p><code>custom_detectors.py</code> for custom detection algorithms</p></td><td><p>Partial</p></td><td><p>FMS Guardrails supports a <code>custom_detectors.py</code> file for defining custom detection algorithms in developer preview. NeMo Guardrails provides the <code>@action</code> decorator for custom Python functions that execute within the NeMo Guardrails pod. The mechanism is different: FMS uses only the IBM Detector API interface, while NeMo uses the action framework integrated with <code>Colang</code> flows, which is more flexible than FMS.</p></td></tr>
<tr><td><p><code>autoConfig</code> automatic detector discovery</p></td><td><p>Not available</p></td><td><p>FMS Guardrails provides the <code>autoConfig</code> field in the <code>GuardrailsOrchestrator</code> custom resource (CR), which automatically discovers labeled detector services in the namespace, configures TLS, and generates orchestrator and gateway <code>ConfigMap</code> objects. NeMo Guardrails does not have an equivalent auto-discovery mechanism. You must manually create <code>ConfigMap</code> objects with your NeMo Guardrails <code>config.yaml</code> and Colang files.</p></td></tr>
<tr><td><p>Guardrails Gateway named-route pipeline presets</p></td><td><p>Available with behavioral differences</p></td><td><p>FMS Guardrails provides the Guardrails Gateway, which defines named pipeline presets with a unique <code>/v1/chat/completions</code> endpoint per pipeline. NeMo Guardrails uses <code>config_id</code>-based configuration switching through the <code>spec.nemoConfigs</code> list. Instead of separate route endpoints, you specify the <code>config_id</code> parameter in the request body. The functionality is equivalent, but the API interaction pattern is different.</p></td></tr>
<tr><td><p><code>trustyai_guardrails_*</code> Prometheus metrics family</p></td><td><p>Different observability model</p></td><td><p>FMS Guardrails exports a family of Prometheus metrics including <code>trustyai_guardrails_orchestrators</code>, <code>trustyai_guardrails_detections</code>, <code>trustyai_guardrails_requests</code>, <code>trustyai_guardrails_errors</code>, and <code>trustyai_guardrails_runtime</code>. NeMo Guardrails uses a different observability model based on built-in OpenTelemetry support. If you have dashboards or alerts that use the <code>trustyai_guardrails_*</code> metrics, you must update them to use the NeMo Guardrails observability data.</p></td></tr>
<tr><td><p>OpenTelemetry exporter CR-level configuration with <code>otelExporter</code></p></td><td><p>Available with differences</p></td><td><p>FMS Guardrails provides the <code>otelExporter</code> field in the <code>GuardrailsOrchestrator</code> CR with configurable OTLP protocol, trace and metrics endpoints, and toggle flags. NeMo Guardrails includes built-in OpenTelemetry support, however it does not expose OpenTelemetry configuration in the CR, so you must configure OpenTelemetry through environment variables in <code>spec.env</code>.</p></td></tr>
<tr><td><p>Per-detector <code>chunker_id</code> and <code>default_threshold</code> tuning</p></td><td><p>Different configuration granularity</p></td><td><p>FMS Guardrails allows per-detector configuration of <code>chunker_id</code> and <code>default_threshold</code> in the Orchestrator <code>ConfigMap</code>. NeMo Guardrails does not have configurable chunker algorithms.</p></td></tr>
<tr><td><p>FMS <code>/api/v2/</code> API endpoints</p></td><td><p>Different API format</p></td><td><p>FMS Guardrails uses <code>/api/v2/chat/completions-detection</code> and related <code>/api/v2/</code> endpoints. NeMo Guardrails uses OpenAI-compatible <code>/v1/chat/completions</code>, <code>v1/checks</code>, <code>v1/models</code>. You must update any client applications that call the FMS API endpoints to use the NeMo <code>/v1/</code> endpoints.</p></td></tr>
</tbody>
</table>
