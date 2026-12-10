---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Architectural differences between FMS and NeMo Guardrails {#migrating-from-fms-to-nemo-guardrails-overview}

Understand the architectural differences between the two frameworks to help you plan your migration and identify the infrastructure changes required to maintain uninterrupted AI safety enforcement.

!!! note
    Starting with Red Hat OpenShift AI 3.5, FMS Guardrails Orchestrator is deprecated and NeMo Guardrails is the sole recommended guardrail framework.

## Why Red Hat is consolidating on NeMo Guardrails {#_why_redhat_is_consolidating_on_nemo_guardrails .section}

Red Hat is standardizing on NeMo Guardrails as the single guardrail framework in Red Hat OpenShift AI for the following reasons:

-   NeMo Guardrails provides a more flexible, programmable approach to AI safety through Colang flows, which you can customize without deploying separate detector services.
-   NeMo Guardrails aligns with the broader NVIDIA AI Enterprise ecosystem and receives active upstream development from NVIDIA.
-   Consolidating on a single framework reduces maintenance overhead and provides a clearer support path for Red Hat OpenShift AI users.

FMS Guardrails Orchestrator remains functional in Red Hat OpenShift AI <ph conref="../shared/variables.dita#variables/product-version"/> but is planned for removal in a future release. You have at minimum one full release cycle to complete your migration.

## Custom resource differences {#_custom_resource_differences .section}

Both frameworks use custom resources managed by the TrustyAI Operator, but the resources have different structures and fields.

FMS Guardrails uses the `GuardrailsOrchestrator` CR, which references external `ConfigMap` objects for orchestrator and gateway configuration, and includes fields for TLS secrets, OpenTelemetry export, and auto-configuration.

NeMo Guardrails uses the `NemoGuardrails` CR, which references `ConfigMap` objects containing NeMo `config.yaml` and Colang `.co` files. The CR supports multiple named configurations through the `spec.nemoConfigs` list, enabling you to switch between guardrail policies at request time by using the `config_id` parameter.

**Custom resource comparison**

<table>
<thead>
<tr><th>Aspect</th><th>FMS GuardrailsOrchestrator CR</th><th>NeMo NemoGuardrails CR</th></tr>
</thead>
<tbody>
<tr><td><p>API group</p></td><td><p><code>trustyai.opendatahub.io/v1alpha1</code></p></td><td><p><code>trustyai.opendatahub.io/v1alpha1</code></p></td></tr>
<tr><td><p>Kind</p></td><td><p><code>GuardrailsOrchestrator</code></p></td><td><p><code>NemoGuardrails</code></p></td></tr>
<tr><td><p>Configuration reference</p></td><td><p><code>spec.orchestratorConfig</code> referencing a single <code>ConfigMap</code></p></td><td><p><code>spec.nemoConfigs</code> list referencing one or more <code>ConfigMap</code> objects per configuration</p></td></tr>
<tr><td><p>Multiple configurations</p></td><td><p>Requires Guardrails Gateway with named pipeline presets</p></td><td><p>Built-in <code>config_id</code> parameter in API requests</p></td></tr>
<tr><td><p>TLS configuration</p></td><td><p><code>spec.tlsSecrets</code> list mounting secrets to <code>/etc/tls/</code></p></td><td><p><code>spec.caBundleConfig.configMapName</code> for CA bundles; credentials through <code>spec.env</code> with <code>secretKeyRef</code></p></td></tr>
<tr><td><p>Authentication</p></td><td><p><code>security.opendatahub.io/enable-auth</code> annotation with kube-rbac-proxy</p></td><td><p><code>security.opendatahub.io/enable-auth</code> annotation with kube-rbac-proxy</p></td></tr>
<tr><td><p>Auto-configuration</p></td><td><p><code>spec.autoConfig</code> with <code>inferenceServiceToGuardrail</code> and <code>detectorServiceLabelToMatch</code></p></td><td><p>Not available</p></td></tr>
<tr><td><p>Observability</p></td><td><p><code>spec.otelExporter</code> with OTLP protocol, endpoints, and toggle flags</p></td><td><p>Built-in OpenTelemetry support</p></td></tr>
<tr><td><p>Replicas</p></td><td><p><code>spec.replicas</code></p></td><td><p><code>spec.replicas</code></p></td></tr>
</tbody>
</table>

## Detection mechanism differences {#_detection_mechanism_differences .section}

FMS Guardrails relies on external detector service pods that run alongside the Orchestrator. Each detector is a separate HTTP service implementing the IBM `/detectors` API, and the Orchestrator fans out requests to these detector pods and aggregates results. This approach requires you to deploy and manage separate `InferenceService` resources for each detector model, such as `granite-guardian-hap-38m` for content moderation or a prompt injection classifier.

Detection is configured through Colang flows and the `config.yaml` file. NeMo Guardrails provides three categories of detection:

-   **Self-contained flows**: Detectors such as Presidio for PII detection and regex-based checks run entirely within the NeMo Guardrails pod without network calls or LLM invocations.
-   **LLM-based flows**: Detectors such as self-check input, self-check output, and content safety checks use an LLM to reason about content safety. You can configure these flows either with the LLM used for inference or an additional LLM that solely performs the previously mentioned guardrail checks.
-   **Hugging Face classifier flows**: The `hf_classifier` rail connects to Hugging Face text classification models served by remote inference engines such as `vLLM`, `KServe`, or `FMS`, or runs them locally in the NeMo Guardrails container. This category provides the closest 1-to-1 correspondence with the FMS external detector model, because you can point the `hf_classifier` rail at the same classifier models you used in FMS.
-   **External server flows**: Detectors such as GLiNER-based PII detection call external services.

## Configuration approach differences {#_configuration_approach_differences .section}

FMS Guardrails configuration uses a `ConfigMap` with a `config.yaml` that defines three top-level sections: `chat_generation` for the model endpoint, `detectors` for the detector server registry, and `tls` for TLS configurations. Each detector entry specifies a hostname, port, optional API token, chunker ID, and default threshold.

NeMo Guardrails configuration uses a `ConfigMap` with a `config.yaml` that defines `models` for the LLM endpoint, `rails` for input, output, and retrieval flow definitions, and optional `prompts` for customizing LLM-based detection prompts. Colang `.co` files provide additional programmable flow logic.

**Configuration approach comparison**

<table>
<thead>
<tr><th>Aspect</th><th>FMS Guardrails</th><th>NeMo Guardrails</th></tr>
</thead>
<tbody>
<tr><td><p>Configuration file</p></td><td><p><code>config.yaml</code> with <code>chat_generation</code>, <code>detectors</code>, <code>tls</code>, <code>passthrough_headers</code></p></td><td><p><code>config.yaml</code> with <code>models</code>, <code>rails</code>, <code>prompts</code>; plus Colang <code>.co</code> files</p></td></tr>
<tr><td><p>Model endpoint</p></td><td><p><code>chat_generation.service.hostname</code> and <code>port</code></p></td><td><p><code>models[].parameters.base_url</code> and <code>models[].model</code></p></td></tr>
<tr><td><p>Detector registration</p></td><td><p>Each detector registered under <code>detectors</code> with hostname, port, type</p></td><td><p>Flows listed under <code>rails.input.flows</code>, <code>rails.output.flows</code>, <code>rails.retrieval.flows</code></p></td></tr>
<tr><td><p>PII detection</p></td><td><p>Built-in regex detector with patterns for SSN, credit card, email, IP, phone</p></td><td><p>Presidio-based <code>detect sensitive data on input/output</code> flow with configurable entity types</p></td></tr>
<tr><td><p>Threshold tuning</p></td><td><p>Per-detector <code>default_threshold</code> and <code>chunker_id</code></p></td><td><p>Flow-level configuration in <code>config.yaml</code> under <code>rails.config</code></p></td></tr>
<tr><td><p>Custom logic</p></td><td><p><code>custom_detectors.py</code> file for developer preview custom algorithms</p></td><td><p><code>@action</code> decorator for custom Python functions; Colang flows for programmable logic</p></td></tr>
</tbody>
</table>

## API endpoint differences {#_api_endpoint_differences .section}

FMS Guardrails exposes the `/api/v2/chat/completions-detection` endpoint, which accepts chat completion requests and returns responses with detection results. The Guardrails Gateway adds `/v1/chat/completions` endpoints with named pipeline presets.

NeMo Guardrails exposes the following OpenAI-compatible endpoints:

-   `/v1/chat/completions` for generating LLM responses with guardrails applied to both input and output.
-   `/v1/checks` for running standalone content checks and applying transformations, such as masking or redacting sensitive data, before sending text to an LLM.

## Deployment topology differences {#_deployment_topology_differences .section}

FMS Guardrails deploys a multi-pod topology: the Orchestrator pod, optional built-in detector sidecar, optional Guardrails Gateway sidecar, and one or more external detector `InferenceService` pods. Each detector model requires its own serving runtime and pod resources.

NeMo Guardrails deploys a single server pod that can run self-contained and LLM-based detection flows internally. However, NeMo Guardrails can also connect to external detection services through the `hf_classifier` rail, which supports `vLLM`, `KServe`, and `FMS` inference endpoints. This means NeMo Guardrails can serve as a single-pod orchestrator with internal detection logic, or be configured with external detectors similar to FMS, connecting to a broader surface of external detection services.

## Capability equivalence mapping {#_capability_equivalence_mapping .section}

The following table maps FMS Guardrails capabilities to their NeMo Guardrails equivalents.

**FMS to NeMo capability mapping**

<table>
<thead>
<tr><th>FMS capability</th><th>NeMo equivalent</th><th>Notes</th></tr>
</thead>
<tbody>
<tr><td><p>Regex PII detection: SSN, credit card, email, IP, phone</p></td><td><p><code>detect sensitive data on input/output</code> flow with Presidio</p></td><td><p>Presidio supports a broader set of entity types than the FMS regex detector. See the NeMo Guardrails configuration examples documentation.</p></td></tr>
<tr><td><p>Hateful and profane language detection: <code>granite-guardian-hap-38m</code> InferenceService</p></td><td><p><code>hf_classifier</code> rail with <code>engine: fms</code> pointing to the existing HAP detector endpoint</p></td><td><p>Reuses the same classifier model and InferenceService. Alternatively, you can use <code>content safety check input/output</code> or <code>self check input/output</code> flows for LLM-based reasoning without a separate InferenceService.</p></td></tr>
<tr><td><p>Prompt injection detection: HF prompt injection classifier InferenceService</p></td><td><p><code>hf_classifier</code> rail pointing to the same classifier endpoint, or <code>self check input</code> flow</p></td><td><p>The <code>hf_classifier</code> rail reuses the same classifier model and InferenceService. Alternatively, <code>self check input</code> uses LLM-based reasoning to detect prompt injection without a separate InferenceService. The self-check flow can use the main inference model or a separate LLM.</p></td></tr>
<tr><td><p>Guardrails Gateway named pipelines</p></td><td><p>Multiple <code>nemoConfigs</code> entries with <code>config_id</code>-based routing</p></td><td><p>Different mechanism but equivalent functionality for switching between guardrail policies.</p></td></tr>
<tr><td><p>TLS with <code>tlsSecrets</code></p></td><td><p><code>caBundleConfig</code> for CA bundles; credentials through <code>spec.env</code> with <code>secretKeyRef</code></p></td><td><p>NeMo uses a different TLS configuration model. See the NeMo Guardrails CR reference.</p></td></tr>
<tr><td><p><code>autoConfig</code> automatic detector discovery</p></td><td><p>Not available</p></td><td><p>No NeMo equivalent. You must manually configure flows in <code>config.yaml</code>.</p></td></tr>
<tr><td><p>OpenTelemetry exporter with <code>otelExporter</code> CR field</p></td><td><p>Built-in OpenTelemetry support</p></td><td><p>NeMo Guardrails includes OpenTelemetry support without requiring explicit CR-level configuration.</p></td></tr>
<tr><td><p><code>custom_detectors.py</code> for custom algorithms</p></td><td><p><code>@action</code> decorator for custom Python functions</p></td><td><p>Partial equivalent. NeMo uses a different mechanism for custom detection logic.</p></td></tr>
<tr><td><p><code>file_type</code> validators: JSON, XML, YAML schema validation</p></td><td><p>Not available</p></td><td><p>No NeMo equivalent. If you rely on file type validation, you must implement a custom action.</p></td></tr>
<tr><td><p>Llama Stack <code>trustyai_fms</code> provider integration</p></td><td><p>Not available</p></td><td><p>No NeMo equivalent. Llama Stack integration is specific to the FMS Guardrails architecture.</p></td></tr>
<tr><td><p><code>trustyai_guardrails_*</code> Prometheus metrics family</p></td><td><p>Different observability model</p></td><td><p>NeMo Guardrails does not expose the same metrics. Monitor NeMo Guardrails through its built-in OpenTelemetry integration.</p></td></tr>
</tbody>
</table>

## Additional resources

-   [FMS Guardrails to NeMo Guardrails capability gaps](fms-to-nemo-guardrails-capability-gaps.md)
