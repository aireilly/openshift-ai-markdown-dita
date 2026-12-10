---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Router configurations and supported topologies {#router-configs-and-supported-topologies}

Router configurations provide advanced routing capabilities for LLM inference workloads, including KV cache-aware scheduling and intelligent request gateway routing. The dashboard filters router configurations based on topology compatibility, ensuring users select only configurations appropriate for their chosen deployment pattern.

Router `LLMInferenceServiceConfig` resources enhance model deployments with intelligent request routing, load balancing, and resource optimization features. Unlike topology configurations that define the fundamental deployment structure, router configurations are optional enhancements that you apply when you need advanced routing capabilities.

**Router configuration capabilities**

Router configurations provide several advanced features for LLM inference:

KV cache-aware scheduling
:   Directs inference requests to model instances with relevant key-value cache entries, reducing redundant computation for similar prompts. This capability is particularly valuable for prefill/decode disaggregate topologies where the scheduler must route requests to appropriate prefill or decode workers.

Intelligent gateway routing
:   Balances inference requests across multiple model replicas based on current load, response time, or custom routing policies. This feature improves throughput and latency for high-volume production deployments.

Request batching
:   Aggregates multiple inference requests into batches to maximize GPU utilization and throughput. Router configurations define batching policies, timeout thresholds, and maximum batch sizes.

Circuit breaking and retry logic
:   Protects model deployments from cascading failures by implementing circuit breaker patterns and intelligent retry strategies when individual model instances become unavailable.

**Topology-based filtering**

The dashboard uses the `opendatahub.io/supported-topologies` annotation to filter router configurations based on the user’s selected deployment topology. This prevents incompatible router configurations from appearing in the wizard and reduces configuration errors.

When you select a deployment topology in the model serving wizard and expand the advanced routing section, the dashboard:

1.  Queries all `LLMInferenceServiceConfig` resources with `opendatahub.io/config-type: router` label
2.  Filters the results client-side based on the `supported-topologies` annotation
3.  Displays only router configurations that include the selected topology type in their annotation

For example, if you select the **Multi-node data-parallel** topology, the dashboard displays only router configs with:

```yaml
metadata:
  annotations:
    opendatahub.io/supported-topologies: '["workload-multi-node-data-parallel"]'
```

Or router configs that include `workload-multi-node-data-parallel` in a list of supported topologies:

```yaml
metadata:
  annotations:
    opendatahub.io/supported-topologies: '["workload-single-node", "workload-multi-node-data-parallel"]'
```

**When to use router configurations**

Router configurations are optional for all deployment topologies. Consider applying a router configuration when:

High throughput requirements
:   Your workload requires processing hundreds or thousands of inference requests per minute, and you need intelligent load balancing across model replicas.

Latency optimization
:   You want to minimize request latency by routing requests to the least-loaded model instances or instances with relevant KV cache entries.

Production stability
:   You need circuit breaking, retry logic, and graceful degradation capabilities to maintain service availability when individual model instances fail.

Cost optimization
:   You want to maximize GPU utilization through request batching and efficient routing policies that reduce idle time.

For development, testing, or low-volume production workloads, you can deploy models without router configurations. The underlying KServe infrastructure provides basic load balancing and routing capabilities.
