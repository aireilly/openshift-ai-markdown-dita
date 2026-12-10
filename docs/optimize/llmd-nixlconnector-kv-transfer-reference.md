---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# NixlConnector KV cache transfer parameters {#llmd-nixlconnector-kv-transfer-reference}

You can configure NIXL KV cache transfer behavior by passing a JSON object to the `--kv-transfer-config` argument in the `VLLM_ADDITIONAL_ARGS` environment variable of the `LLMInferenceService` CR template containers. The `NixlConnector` is the vLLM plugin that manages high-speed GPU memory transfers between prefill and decode pods in disaggregated serving deployments.

`--kv-transfer-config` arguments
:   The `--kv-transfer-config` argument accepts the following JSON parameters:

**NixlConnector kv-transfer-config parameters**

<table>
<thead>
<tr><th>Parameter</th><th>Type</th><th>Default</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p><code>kv_connector</code></p></td><td><p>String</p></td><td><p>None</p></td><td><p>Specifies the KV cache connector plugin to use. Set to <code>NixlConnector</code> for NIXL-based GPU memory transfers.</p></td></tr>
<tr><td><p><code>kv_role</code></p></td><td><p>String</p></td><td><p>None</p></td><td><p>Specifies the role of the pod in the disaggregated topology. Set to <code>kv_both</code> so that each pod can both send and receive KV cache data.</p></td></tr>
<tr><td><p><code>kv_load_failure_policy</code></p></td><td><p>String</p></td><td><p><code>fail</code></p></td><td><p>Specifies the behavior when a KV cache transfer fails. Set to <code>fail</code> to reject the request and return an error to the client. Set to <code>recompute</code> to fall back to local prefill computation on the decode pod, which avoids errors but reduces the benefit of disaggregation.</p></td></tr>
<tr><td><p><code>kv_connector_extra_config</code></p></td><td><p>JSON object</p></td><td><p><code>{}</code></p></td><td><p>Specifies additional configuration for the <code>NixlConnector</code>. This object accepts transport-specific parameters.</p></td></tr>
</tbody>
</table>

KV role configuration
:   In a disaggregated Distributed Inference with llm-d deployment, set `kv_role` to `kv_both` on all pods. This value allows each pod to both send and receive KV cache data, which is the configuration used by the Distributed Inference with llm-d routing and scheduling layer.

KV load failure policy options
:   The `kv_load_failure_policy` parameter controls how the system responds when a NIXL KV cache transfer fails between prefill and decode pods.

**kv\_load\_failure\_policy comparison**

<table>
<thead>
<tr><th>Policy</th><th>Behavior</th><th>Recommended use</th></tr>
</thead>
<tbody>
<tr><td><p><code>fail</code></p></td><td><p>The request fails immediately with an error. The client must retry. This is the default policy.</p></td><td><p>Production workloads where you prefer explicit failure detection over silent performance degradation. Use this policy when your client applications can handle retries.</p></td></tr>
<tr><td><p><code>recompute</code></p></td><td><p>The decode pod falls back to local prefill computation. The request completes, but with higher latency because the decode pod repeats the prefill work.</p></td><td><p>Workloads where request completion is more important than optimal latency. Use this policy during rolling upgrades or in environments where transient NIXL failures are expected.</p></td></tr>
</tbody>
</table>

NIXL compatibility hash
:   The `NixlConnector` generates a compatibility hash for each pod based on the model configuration, tensor parallelism settings, and vLLM version. Two pods can exchange KV cache data only when their hashes match. Hash mismatches commonly occur during rolling upgrades when new pods run a different vLLM version or configuration than existing pods.

The compatibility hash includes the following fields:

-   vLLM version
-   NixlConnector version
-   Model name
-   Model data type and KV cache data type
-   Number of KV heads and head size
-   Number of hidden layers
-   Attention backend name
-   Hybrid memory allocator enabled
-   Cross-layer blocks enabled

The hash does not include `kv_role`, tensor parallelism degree, block size, replica count, or environment variables unrelated to model serving. Tensor parallelism and block size are intentionally excluded to support heterogeneous configurations between prefill and decode pods.

NIXL networking environment variables
:   You can configure the following environment variables for NIXL networking in the `LLMInferenceService` CR template:

**NIXL environment variables**

<table>
<thead>
<tr><th>Variable</th><th>Default</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p><code>VLLM_NIXL_SIDE_CHANNEL_PORT</code></p></td><td><p><code>5600</code></p></td><td><p>Specifies the TCP port used for NIXL side-channel communication between pods. Each pod listens on this port to exchange metadata and coordinate KV cache transfers.</p></td></tr>
<tr><td><p><code>VLLM_NIXL_SIDE_CHANNEL_HOST</code></p></td><td><p><code>localhost</code></p></td><td><p>Specifies the hostname or IP address for the NIXL side-channel listener. You must set this to the pod’s IP address by using a <code>fieldRef</code> to <code>status.podIP</code> so that other pods can connect for KV cache transfers. The default value of <code>localhost</code> does not allow connections from other pods.</p></td></tr>
</tbody>
</table>

## Additional resources

-   [vLLM NixlConnector usage guide](https://docs.vllm.ai/en/stable/features/nixl_connector_usage/)
