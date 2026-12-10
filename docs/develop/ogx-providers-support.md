---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# OGX API provider support {#ogx-providers-support}

You can use OGX to enable various Provider APIs and providers in OpenShift AI. The following table lists the supported providers included in OpenShift AI, enablement environment variables, disconnected environment support, and its current support status.

!!! warning
    The support status of the OGX API providers has shifted between Technology Preview and Developer Preview across OpenShift AI versions.

<table>
<thead>
<tr><th><b>Provider API</b></th><th><b>Providers</b></th><th><b>How to Enable</b></th><th><b>Disconnected support</b></th><th><b>Support status</b></th></tr>
</thead>
<tbody>
<tr><td><p>Responses</p></td><td><p><code>inline::builtin</code></p></td><td><p>Enabled by default</p></td><td><p>Yes</p></td><td><p>Developer Preview</p></td></tr>
<tr><td><p>Messages</p></td><td><p><code>inline::builtin</code></p></td><td><p>Enabled by default</p></td><td><p>Yes</p></td><td><p>Developer Preview</p></td></tr>
<tr><td rowspan="2"><p>Dataset_IO</p></td><td><p><code>inline::localfs</code></p></td><td><p>Enabled by default</p></td><td><p>Yes</p></td><td><p>Technology Preview</p></td></tr>
<tr><td><p><code>remote::huggingface</code></p></td><td><p>Enabled by default</p></td><td><p>No</p></td><td><p>Technology Preview</p></td></tr>
<tr><td rowspan="2"><p>Files</p></td><td><p><code>inline::localfs</code></p></td><td><p>Enabled by default</p></td><td><p>No</p></td><td><p>Technology Preview</p></td></tr>
<tr><td><p><code>remote::s3</code></p></td><td><p>Set the <code>ENABLE_S3</code> environment variable to <code>"true"</code></p></td><td><p>Yes</p></td><td><p>Developer Preview</p></td></tr>
<tr><td rowspan="9"><p>Inference</p></td><td><p><code>remote::vllm</code></p></td><td><p>Set the <code>VLLM_URL</code> environment variable</p></td><td><p>Yes</p></td><td><p>Technology Preview</p></td></tr>
<tr><td><p><code>inline::sentence-transformers</code></p></td><td><p>Set the <code>ENABLE_SENTENCE_TRANSFORMERS</code> environment variable to <code>"true"</code></p></td><td><p>Yes</p></td><td><p>Technology Preview</p></td></tr>
<tr><td><p><code>remote::azure</code></p></td><td><p>Set the <code>AZURE_API_KEY</code> environment variable</p></td><td><p>No</p></td><td><p>Technology Preview</p></td></tr>
<tr><td><p><code>remote::gemini</code></p></td><td><p>Set the <code>ENABLE_GEMINI</code> environment variable</p></td><td><p>No</p></td><td><p>Developer Preview</p></td></tr>
<tr><td><p><code>remote::anthropic</code></p></td><td><p>Set the <code>ANTHROPIC_API_KEY</code> environment variable</p></td><td><p>No</p></td><td><p>Developer Preview</p></td></tr>
<tr><td><p><code>remote::bedrock</code></p></td><td><p>Set the <code>AWS_ACCESS_KEY_ID</code> environment variable</p></td><td><p>No</p></td><td><p>Technology Preview</p></td></tr>
<tr><td><p><code>remote::openai</code></p></td><td><p>Set the <code>OPENAI_API_KEY</code> environment variable</p></td><td><p>No</p></td><td><p>Technology Preview</p></td></tr>
<tr><td><p><code>remote::vertexai</code></p></td><td><p>Set the <code>VERTEX_AI_PROJECT</code> environment variable</p></td><td><p>No</p></td><td><p>Technology Preview</p></td></tr>
<tr><td><p><code>remote::watsonx</code></p></td><td><p>Set the <code>WATSONX_API_KEY</code> environment variable</p></td><td><p>No</p></td><td><p>Technology Preview</p></td></tr>
<tr><td rowspan="4"><p>Tool_Runtime</p></td><td><p><code>remote::model-context-protocol</code></p></td><td><p>Enabled by default</p></td><td><p>No</p></td><td><p>Developer Preview</p></td></tr>
<tr><td><p><code>inline::rag-runtime</code></p></td><td><p>Enabled by default</p></td><td><p>No</p></td><td><p>Developer Preview</p></td></tr>
<tr><td><p><code>remote::brave-search</code></p></td><td><p>Enabled by default</p></td><td><p>No</p></td><td><p>Developer Preview</p></td></tr>
<tr><td><p><code>remote::tavily-search</code></p></td><td><p>Enabled by default</p></td><td><p>No</p></td><td><p>Developer Preview</p></td></tr>
<tr><td rowspan="5"><p>Vector_IO</p></td><td><p><code>inline::faiss</code></p></td><td><p>Set the <code>ENABLE_FAISS</code> environment variable</p></td><td><p>No</p></td><td><p>Technology Preview</p></td></tr>
<tr><td><p><code>inline::milvus</code></p></td><td><p>Set the <code>ENABLE_INLINE_MILVUS</code> environment variable to <code>"true"</code></p></td><td><p>Yes</p></td><td><p>Technology Preview</p></td></tr>
<tr><td><p><code>remote::milvus</code></p></td><td><p>Set the <code>MILVUS_ENDPOINT</code> environment variable</p></td><td><p>Yes</p></td><td><p>Technology Preview</p></td></tr>
<tr><td><p><code>remote::pgvector</code></p></td><td><p>Set the <code>ENABLE_PGVECTOR</code> environment variable</p></td><td><p>Yes</p></td><td><p>Technology Preview</p></td></tr>
<tr><td><p><code>remote::qdrant</code></p></td><td><p>Set the <code>ENABLE_QDRANT</code> environment variable</p></td><td><p>Yes</p></td><td><p>Technology Preview</p></td></tr>
<tr><td rowspan="5"><p>File Processors</p></td><td><p><code>inline::auto</code></p></td><td><p>Enabled by default</p></td><td><p>No</p></td><td><p>Developer Preview</p></td></tr>
<tr><td><p><code>inline::docling</code></p></td><td><p>Dependency only. Requires a custom <code>config.yaml</code> file</p></td><td><p>No</p></td><td><p>Developer Preview</p></td></tr>
<tr><td><p><code>inline::markitdown</code></p></td><td><p>Dependency only. Requires a custom <code>config.yaml</code> file</p></td><td><p>No</p></td><td><p>Developer Preview</p></td></tr>
<tr><td><p><code>inline::pypdf</code></p></td><td><p>Dependency only. Requires a custom <code>config.yaml</code> file</p></td><td><p>No</p></td><td><p>Developer Preview</p></td></tr>
<tr><td><p><code>remote::docling-serve</code></p></td><td><p>Dependency only. Requires a custom <code>config.yaml</code> file</p></td><td><p>No</p></td><td><p>Developer Preview</p></td></tr>
</tbody>
</table>

!!! note
    Any providers labeled as `Dependency only` are not included in the default runtime `config.yaml` file, but their dependencies are pre-installed in the container image. To use those providers, pass a custom `config.yaml` at runtime that includes the provider definitions.
