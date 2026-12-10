---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Secrets management {#ogx-secrets-management}

Every secret required by the OGX deployment is referenced using `SecretKeyRef` in the `OGXServer` Custom Resource Definition \(CRD\). The operator automatically injects them as environment variables into the OGX server container. To ensure proper discovery and caching by the operator, each referenced Kubernetes Secret must reside in the same namespace as the `OGXServer` instance and carry the `ogx.io/watch: "true"` label.

**Secret configuration inventory**

<table>
<thead>
<tr><th>Provider category</th><th>CRD field path</th><th>Secret field</th><th>Environment variable pattern</th><th>Required</th></tr>
</thead>
<tbody>
<tr><td><p>Inference - vLLM</p></td><td><p><code>spec.providers.inference.remote.vllm[].apiToken</code></p></td><td><p>API token</p></td><td><p><code>OGX_&lt;ID&gt;_API_TOKEN</code></p></td><td><p>Optional</p></td></tr>
<tr><td><p>Inference - OpenAI</p></td><td><p><code>spec.providers.inference.remote.openai[].apiKey</code></p></td><td><p>API key</p></td><td><p><code>OGX_&lt;ID&gt;_API_KEY</code></p></td><td><p>Required</p></td></tr>
<tr><td><p>Inference - Azure</p></td><td><p><code>spec.providers.inference.remote.azure[].apiKey</code></p></td><td><p>API key</p></td><td><p><code>OGX_&lt;ID&gt;_API_KEY</code></p></td><td><p>Required</p></td></tr>
<tr><td><p>Inference - Bedrock</p></td><td><p><code>spec.providers.inference.remote.bedrock[].apiKey</code></p></td><td><p>API key</p></td><td><p><code>OGX_&lt;ID&gt;_API_KEY</code></p></td><td><p>Optional</p></td></tr>
<tr><td><p>Inference - Bedrock</p></td><td><p><code>spec.providers.inference.remote.bedrock[].awsAccessKeyId</code></p></td><td><p>AWS access key</p></td><td><p><code>OGX_&lt;ID&gt;_AWS_ACCESS_KEY_ID</code></p></td><td><p>Optional</p></td></tr>
<tr><td><p>Inference - Bedrock</p></td><td><p><code>spec.providers.inference.remote.bedrock[].awsSecretAccessKey</code></p></td><td><p>AWS secret key</p></td><td><p><code>OGX_&lt;ID&gt;_AWS_SECRET_ACCESS_KEY</code></p></td><td><p>Optional</p></td></tr>
<tr><td><p>Inference - Bedrock</p></td><td><p><code>spec.providers.inference.remote.bedrock[].awsSessionToken</code></p></td><td><p>AWS session token</p></td><td><p><code>OGX_&lt;ID&gt;_AWS_SESSION_TOKEN</code></p></td><td><p>Optional</p></td></tr>
<tr><td><p>Inference - WatsonX</p></td><td><p><code>spec.providers.inference.remote.watsonx[].apiKey</code></p></td><td><p>API key</p></td><td><p><code>OGX_&lt;ID&gt;_API_KEY</code></p></td><td><p>Required</p></td></tr>
<tr><td><p>VectorIO - Pgvector</p></td><td><p><code>spec.providers.vectorIo.remote.pgvector[].password</code></p></td><td><p>DB password</p></td><td><p><code>OGX_&lt;ID&gt;_PASSWORD</code></p></td><td><p>Required</p></td></tr>
<tr><td><p>VectorIO - Milvus</p></td><td><p><code>spec.providers.vectorIo.remote.milvus[].token</code></p></td><td><p>Auth token</p></td><td><p><code>OGX_&lt;ID&gt;_TOKEN</code></p></td><td><p>Optional</p></td></tr>
<tr><td><p>VectorIO - Qdrant</p></td><td><p><code>spec.providers.vectorIo.remote.qdrant[].apiKey</code></p></td><td><p>API key</p></td><td><p><code>OGX_&lt;ID&gt;_API_KEY</code></p></td><td><p>Optional</p></td></tr>
<tr><td><p>ToolRuntime - BraveSearch</p></td><td><p><code>spec.providers.toolRuntime.remote.braveSearch[].apiKey</code></p></td><td><p>API key</p></td><td><p><code>OGX_&lt;ID&gt;_API_KEY</code></p></td><td><p>Required</p></td></tr>
<tr><td><p>ToolRuntime - TavilySearch</p></td><td><p><code>spec.providers.toolRuntime.remote.tavilySearch[].apiKey</code></p></td><td><p>API key</p></td><td><p><code>OGX_&lt;ID&gt;_API_KEY</code></p></td><td><p>Required</p></td></tr>
<tr><td><p>Files - S3</p></td><td><p><code>spec.providers.files.remote.s3.awsAccessKeyId</code></p></td><td><p>AWS access key</p></td><td><p><code>OGX_REMOTE_S3_AWS_ACCESS_KEY_ID</code></p></td><td><p>Optional</p></td></tr>
<tr><td><p>Files - S3</p></td><td><p><code>spec.providers.files.remote.s3.awsSecretAccessKey</code></p></td><td><p>AWS secret key</p></td><td><p><code>OGX_REMOTE_S3_AWS_SECRET_ACCESS_KEY</code></p></td><td><p>Optional</p></td></tr>
<tr><td><p>FileProcessors - DoclingServe</p></td><td><p><code>spec.providers.fileProcessors.remote.doclingServe.apiKey</code></p></td><td><p>API key</p></td><td><p><code>OGX_&lt;ID&gt;_API_KEY</code></p></td><td><p>Optional</p></td></tr>
<tr><td><p>Storage - Redis (KV)</p></td><td><p><code>spec.storage.kv.password</code></p></td><td><p>Redis password</p></td><td><p><code>OGX_STORAGE_KV_PASSWORD</code></p></td><td><p>Optional</p></td></tr>
<tr><td><p>Storage - PostgreSQL (SQL)</p></td><td><p><code>spec.storage.sql.connectionString</code></p></td><td><p>Connection string</p></td><td><p><code>OGX_STORAGE_SQL_CONNECTION_STRING</code></p></td><td><p>Required when <code>type=postgres</code></p></td></tr>
</tbody>
</table>

## Operator secret collection mechanism {#_operator_secret_collection_mechanism .section}

The operator walks the OGXServer spec at reconciliation time to collect all secret references:

1.  `CollectSecretRefs` calls `collectSecretRefsRaw()` which walks each provider category: inference, vectorIo, toolRuntime, files, batches, responses, fileProcessors, and storage.
2.  Environment variable naming follows the pattern `OGX_<PROVIDER_ID>_<FIELD>`:
    1.  `buildEnvVarName`, with the `providerID` and `field` parameters, constructs the name.
    2.  `normalizeEnvVarField()` uppercases the provider ID, replaces non-alphanumeric characters with \_, collapses consecutive underscores, and trims leading/trailing underscores.
    3.  Example: provider ID `remote-openai` \+ `field API_KEY` → OGX\_REMOTE\_OPENAI\_API\_KEY
3.  The Config injection uses `envVarRef`, with the `providerID` and `field` parameters, to produce `${env.OGX_<ID>_<FIELD>}` substitution strings in the generated `config.yaml`. The OGX server resolves these at startup.
4.  Then de-duplication occurs: When multiple providers reference the same secret, the first seen environment variable duplicates are silently dropped.
5.  Collision detection: `ValidateSecretRefEnvVarNames()` runs during webhook validation. If two different providers would produce the same env var name pointing to different secrets, the CRD update is rejected.

## Provisioning and rotation {#_provisioning_and_rotation .section}

**Provisioning a `Secret` CR example**

```yaml
apiVersion: v1
kind: Secret
metadata:
  name: <my-openai-creds>
  namespace: ogx-system           # must match OGXServer namespace
  labels:
    ogx.io/watch: "true"          # required for operator cache detection
type: Opaque
data:
  api-key: <base64-encoded-key>
```

where:

`<my-openai-creds>`
:   Specifies the name of the Secret. Must be a minimum of 1 character and a valid Kubernetes Secret name.

`<base64-encoded-key>`
:   Specifies the base64-encoded API key. Must be a minimum of 1 character, maximum of 253 characters, and match `^[a-zA-Z0-9]([a-zA-Z0-9\-_.]*[a-zA-Z0-9])?$`.

**Rotation workflow:**

1.  Update the Kubernetes Secret data, for example `kubectl patch`, `secret`, `my-openai-creds`.
2.  The operator detects the `Secret` change via the watched cache
3.  The operator reconciles the OGXServer Deployment — environment variable bindings use secretKeyRef, so the kubelet injects updated values
4.  The Deployment rolls pods with updated secret values

Secrets with the `ogx.io/watch: "true"` label trigger immediately. Secrets without this label are read via a non-cached API client with eventual consistency.

!!! important
    Never store secrets in the `OGXServer` CR spec itself, you need to always use `SecretKeyRef` references to Kubernetes Secrets. The operator never reads secret data directly. The operator only passes references to the kubelet for injection.
