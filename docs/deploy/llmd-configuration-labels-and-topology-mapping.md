---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Deployment topology configuration labels {#llmd-configuration-labels-and-topology-mapping}

`LLMInferenceServiceConfig` resources use the `opendatahub.io/config-type` label to categorize configurations by topology type. The dashboard uses these labels to discover and filter configurations in the model serving wizard.

**Configuration type label values**

<table>
<thead>
<tr><th>Label value</th><th>Topology pattern</th></tr>
</thead>
<tbody>
<tr><td><p><code>workload-single-node</code></p></td><td><p>Single-node deployment topology</p></td></tr>
<tr><td><p><code>workload-multi-node-data-parallel</code></p></td><td><p>Multi-node data-parallel deployment topology</p></td></tr>
<tr><td><p><code>workload-single-node-pd</code></p></td><td><p>Single-node disaggregated prefill/decode topology</p></td></tr>
<tr><td><p><code>workload-multi-node-data-parallel-pd</code></p></td><td><p>Multi-node disaggregated prefill/decode topology</p></td></tr>
<tr><td><p><code>router</code></p></td><td><p>Advanced routing configuration, filtered by <code>supported-topologies</code> annotation</p></td></tr>
</tbody>
</table>

Router configurations use the `opendatahub.io/supported-topologies` annotation to specify which deployment topologies they are compatible with. The annotation value is a JSON array of topology type strings. Valid topology type strings are:

-   `workload-single-node`
-   `workload-multi-node-data-parallel`
-   `workload-single-node-pd`
-   `workload-multi-node-data-parallel-pd`
