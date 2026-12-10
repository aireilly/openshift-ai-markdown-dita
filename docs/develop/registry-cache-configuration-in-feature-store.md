---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Registry cache configuration in Feature Store {#registry-cache-configuration-in-feature-store}

You can eliminate registry-related latency spikes, and control how quickly schema changes reach serving pods, by configuring the registry cache. The cache strategy you choose directly affects p99 latency stability and schema propagation speed.

## Troubleshoot synchronous registry refreshes {#_troubleshoot_synchronous_registry_refreshes .section}

The default registry configuration uses synchronous cache refresh. When the TTL expires, the next `get_online_features()` call blocks while the server downloads and deserializes the full registry again. For large registries, this process adds tens of milliseconds to a single request.

The following diagram explains synchronous registry refreshes:

```
Request N   →  cache hit (fast path)
  ...TTL expires...
Request N+1 →  cache miss → synchronous download → response delayed
Request N+2 →  cache hit (fast path again)
```

## Background thread refresh strategies {#_background_thread_refresh_strategies .section}

You can configure the registry to refresh in a background thread so that no serving request blocks a download. Set `cache_mode: thread` in the registry configuration inside the secret used by the Operator.

The following YAML shows how to set background thread refresh:

```yaml
registry:
  registry_type: sql
  path: postgresql://<DB_USERNAME>:<DB_PASSWORD>@<DB_HOST>:5432/feast
  cache_mode: thread
  cache_ttl_seconds: 300
```

If you set `cache_mode: thread`, the system performs the following actions:

-   The server populates the cache at startup.
-   A background thread refreshes the cache every `cache_ttl_seconds`.
-   Serving requests read from the in-memory cache without blocking.

For file-based registry deployments, set these fields directly on the custom resource \(CR\):

```yaml
spec:
  services:
    registry:
      local:
        persistence:
          file:
            cache_mode: thread
            cache_ttl_seconds: 300
```

!!! note
    If you deploy SQL-backed registries by using the Operator, configure `cache_mode` and `cache_ttl_seconds` in the YAML payload of the secret instead of in the custom resource \(CR\). The `registryTTLSeconds` field in the Operator CR controls how often the online server refreshes. Verify that the secret and the CR are consistent.

## Freshness compared to performance tradeoff {#_freshness_compared_to_performance_tradeoff .section}

The registry contains only metadata, not feature values. When someone runs `feast apply` to modify a feature view, the change is invisible to serving pods until the cache next refreshes.

Lower TTL of 10-30 seconds
:   -   Schema changes propagate faster to serving pods.
-   Each refresh re-downloads and deserializes the entire registry, consuming CPU and network bandwidth.
-   With `cache_mode: sync`, lower TTL means more frequent latency spikes.
-   With `cache_mode: thread`, background threads compete with Gunicorn workers for CPU, which can increase p99 latency on CPU-constrained pods.

Higher TTL of 300-600 seconds
:   -   Fewer refreshes reduce CPU contention, resulting in more stable p99 latency.
-   Schema changes take longer to propagate, up to `cache_ttl_seconds` delay.
-   Usually acceptable in production where schema changes go through CI/CD.

Memory impact: The full registry is deserialized into memory on each worker process. With 4 workers x 5 replicas = 20 in-memory copies of the registry. A higher TTL reduces the CPU cost of periodic deserialization.

## Recommendations based on your cache scenario {#_recommendations_based_on_your_cache_scenario .section}

The following table provides recommendations based on your cache scenario:

<table>
<thead>
<tr><th>Scenario</th><th><code>cache_mode</code></th><th><code>cache_ttl_seconds</code></th></tr>
</thead>
<tbody>
<tr><td><p>Development or iterative testing</p></td><td><p><code>sync</code> (default)</p></td><td><p>5-10</p></td></tr>
<tr><td><p>Production with low-latency serving requirements</p></td><td><p><code>thread</code></p></td><td><p>300</p></td></tr>
<tr><td><p>Production with frequent schema modifications</p></td><td><p><code>thread</code></p></td><td><p>60</p></td></tr>
</tbody>
</table>
