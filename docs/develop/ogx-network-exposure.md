---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Network exposure {#ogx-network-exposure}

The following documentation provides a reference for OGX networking configurations.

**Ingress ports**

**Ingress ports details**

<table>
<thead>
<tr><th>Port</th><th>Protocol</th><th>Component</th><th>Purpose</th><th>Configurable</th></tr>
</thead>
<tbody>
<tr><td><p>443/TCP</p></td><td><p>HTTPS</p></td><td><p>Gateway API, Envoy</p></td><td><p>External client access with TLS termination</p></td><td><p>Platform-level</p></td></tr>
<tr><td><p>8321/TCP (default)</p></td><td><p>HTTP</p></td><td><p>OGX Server</p></td><td><p>API server, cluster-internal only</p></td><td><p>Yes — spec.network.port (1-65535, default 8321)</p></td></tr>
<tr><td><p>Configurable</p></td><td><p>HTTP</p></td><td><p>OGX Server</p></td><td><p>Prometheus metrics only when monitoring is configured</p></td><td><p>Yes — spec.monitoring.metricsPort</p></td></tr>
<tr><td><p>9443/TCP</p></td><td><p>HTTPS</p></td><td><p>OGX Operator, webhook</p></td><td><p>ValidatingWebhookConfiguration for OGXServer CRD validation</p></td><td><p>No</p></td></tr>
<tr><td><p>8080/TCP</p></td><td><p>HTTP</p></td><td><p>OGX Operator</p></td><td><p>Prometheus metrics, localhost-bound</p></td><td><p>No</p></td></tr>
<tr><td><p>8081/TCP</p></td><td><p>HTTP</p></td><td><p>OGX Operator</p></td><td><p>Health/readiness probes</p></td><td><p>No</p></td></tr>
</tbody>
</table>

**Egress destinations**

OGX pods initiate connections to remote providers and storage backends. No egress occurs unless a provider or storage type is configured. Destinations can be specified in the following ways:

-   **CRD fields** - For example: `spec.providers.inference.remote.vllm[].endpoint`.
-   **Environment variables** - The default OGX distribution `config.yaml` file uses `${env.VLLM_URL}`, `${env.OPENAI_BASE_URL}`, etc., which are set with Secrets or ConfigMaps CRs.
-   **Custom config override** - A full `config.yaml` supplied via `spec.overrideConfig`, where endpoints are specified directly in the provider configuration.

**Egress destinations for each provider**

<table>
<thead>
<tr><th>Destination</th><th>Protocol</th><th>Default Port</th><th>Configuration</th></tr>
</thead>
<tbody>
<tr><td><p>vLLM endpoint</p></td><td><p>HTTPS</p></td><td><p>User-supplied</p></td><td><p><code>spec.providers.inference.remote.vllm[].endpoint</code></p></td></tr>
<tr><td><p>OpenAI API</p></td><td><p>HTTPS</p></td><td><p>443, api.openai.com</p></td><td><p><code>spec.providers.inference.remote.openai[].endpoint</code></p></td></tr>
<tr><td><p>Azure OpenAI</p></td><td><p>HTTPS</p></td><td><p>User-supplied</p></td><td><p><code>spec.providers.inference.remote.azure[].endpoint</code></p></td></tr>
<tr><td><p>AWS Bedrock</p></td><td><p>HTTPS (SigV4)</p></td><td><p>443 (region-derived)</p></td><td><p><code>spec.providers.inference.remote.bedrock[].region</code></p></td></tr>
<tr><td><p>WatsonX</p></td><td><p>HTTPS</p></td><td><p>User-supplied</p></td><td><p><code>spec.providers.inference.remote.watsonx[].endpoint</code></p></td></tr>
<tr><td><p>Google Vertex AI</p></td><td><p>HTTPS</p></td><td><p>443 (project/location-derived)</p></td><td><p><code>spec.providers.inference.remote.vertexai[]</code></p></td></tr>
<tr><td><p>PostgreSQL (Pgvector)</p></td><td><p>TCP (pg wire)</p></td><td><p>5432</p></td><td><p><code>spec.providers.vectorIo.remote.pgvector[].host</code>, <code>.port</code></p></td></tr>
<tr><td><p>Milvus</p></td><td><p>gRPC / HTTPS</p></td><td><p>User-supplied</p></td><td><p><code>spec.providers.vectorIo.remote.milvus[].uri</code></p></td></tr>
<tr><td><p>Qdrant</p></td><td><p>REST or gRPC</p></td><td><p>User-supplied</p></td><td><p><code>spec.providers.vectorIo.remote.qdrant[].url</code>, <code>.host</code>, <code>.port</code>, <code>.grpcPort</code></p></td></tr>
<tr><td><p>Brave Search API</p></td><td><p>HTTPS</p></td><td><p>443 (SaaS)</p></td><td><p><code>spec.providers.toolRuntime.remote.braveSearch[]</code> (no endpoint override)</p></td></tr>
<tr><td><p>Tavily Search API</p></td><td><p>HTTPS</p></td><td><p>443 (SaaS)</p></td><td><p><code>spec.providers.toolRuntime.remote.tavilySearch[]</code> (no endpoint override)</p></td></tr>
<tr><td><p>S3 (file storage)</p></td><td><p>HTTPS</p></td><td><p>443 or custom</p></td><td><p><code>spec.providers.files.remote.s3.endpointUrl</code></p></td></tr>
<tr><td><p>Docling Serve</p></td><td><p>HTTPS</p></td><td><p>User-supplied</p></td><td><p><code>spec.providers.fileProcessors.remote.doclingServe.baseUrl</code></p></td></tr>
<tr><td><p>Redis (KV storage)</p></td><td><p>TCP (Redis)</p></td><td><p>6379 (typical)</p></td><td><p><code>spec.storage.kv.endpoint</code></p></td></tr>
<tr><td><p>PostgreSQL (SQL storage)</p></td><td><p>TCP (pg wire)</p></td><td><p>Via connection string</p></td><td><p><code>spec.storage.sql.connectionString</code></p></td></tr>
</tbody>
</table>

The "Configuration" column displays CRD field paths. When using the default distribution config, the same destinations are set via environment variables:

**Environment variable fields**

<table>
<thead>
<tr><th>Destination</th><th>Environment variable</th></tr>
</thead>
<tbody>
<tr><td><p>vLLM</p></td><td><p><code>VLLM_URL</code></p></td></tr>
<tr><td><p>OpenAI</p></td><td><p><code>OPENAI_BASE_URL</code></p></td></tr>
<tr><td><p>Azure OpenAI</p></td><td><p><code>AZURE_API_BASE</code></p></td></tr>
<tr><td><p>AWS Bedrock</p></td><td><p><code>AWS_DEFAULT_REGION</code></p></td></tr>
<tr><td><p>WatsonX</p></td><td><p><code>WATSONX_BASE_URL</code></p></td></tr>
<tr><td><p>Pgvector</p></td><td><p><code>PGVECTOR_HOST</code>, <code>PGVECTOR_PORT</code></p></td></tr>
<tr><td><p>Milvus</p></td><td><p><code>MILVUS_ENDPOINT</code></p></td></tr>
<tr><td><p>Qdrant</p></td><td><p><code>QDRANT_URL</code>, <code>QDRANT_HOST</code>, <code>QDRANT_PORT</code></p></td></tr>
<tr><td><p>S3</p></td><td><p><code>S3_ENDPOINT_URL</code></p></td></tr>
<tr><td><p>PostgreSQL</p></td><td><p><code>POSTGRES_HOST</code>, <code>POSTGRES_PORT</code></p></td></tr>
</tbody>
</table>

**Internal communication paths**

<table>
<thead>
<tr><th>Source</th><th>Destination</th><th>Protocol</th><th>Port</th><th>Purpose</th></tr>
</thead>
<tbody>
<tr><td><p>Gateway / Ingress</p></td><td><p>OGX Server Pod</p></td><td><p>HTTP</p></td><td><p><code>spec.network.port</code>, default <code>8321</code></p></td><td><p>API request forwarding via ClusterIP Service</p></td></tr>
<tr><td><p>Prometheus</p></td><td><p>OGX Server Pod</p></td><td><p>HTTP</p></td><td><p><code>spec.monitoring.metricsPort</code>, if configured</p></td><td><p>Metrics scraping via ServiceMonitor</p></td></tr>
<tr><td><p>Kubernetes API Server</p></td><td><p>OGX Operator, webhook</p></td><td><p>HTTPS</p></td><td><p><code>9443</code></p></td><td><p>OGXServer CRD validation, via webhook Service on port 443</p></td></tr>
<tr><td><p>OGX Operator</p></td><td><p>Kubernetes API</p></td><td><p>HTTPS</p></td><td><p><code>443</code>, api-server</p></td><td><p>Reconciliation, status updates, RBAC checks</p></td></tr>
<tr><td><p>OGX Operator</p></td><td><p>OGX Server Pod</p></td><td><p>HTTP</p></td><td><p><code>spec.network.port</code></p></td><td><p>Provider and version status probes</p></td></tr>
</tbody>
</table>
