---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Feature Store request lifecycle {#feature-store-request-lifecycle}

You can identify and resolve latency bottlenecks in your Feature Store deployment by understanding the `get_online_features()` request lifecycle. To meet your serving latency requirements, identify where time is spent in each request stage to target your tuning efforts.

## Request lifecycle stages {#_request_lifecycle_stages .section}

Each online feature request cycles through the following stages:

1.  **Registry lookup** - The server resolves feature references to metadata using its local in-memory cache.
2.  **Online store read** - The server fetches feature values from the backend database. This stage adds latency from network input/output \(I/O\) to the store.
3.  **On-demand transformation** - If the request includes on-demand feature views \(ODFV\), the server runs the corresponding transformation functions. This CPU-bound stage adds cost proportional to the number and complexity of the on-demand feature views.
4.  **Response serialization** - The server encodes the result as JSON for the HTTP response.

In most production deployments, the online store reads stage accounts for most request latency. If you do not configure background refresh, registry refreshes can cause latency spikes. The on-demand transformation stage applies only when on-demand feature views are present.

!!! note
    You can enable Prometheus metrics on the online server, to track stage processing times. The `feast_feature_server_online_store_read_duration_seconds` histogram isolates store read time, and the `feast_feature_server_transformation_duration_seconds` histogram isolates ODFV transformation time. Compare these with the overall `feast_feature_server_request_latency_seconds` histogram to identify any bottlenecks.

## Feature view structuring for performance {#_feature_view_structuring_for_performance .section}

You can organize features into feature views to reduce latency. When the server processes a `get_online_features()` call, it groups requested features by source feature view and issues one read per group. For synchronous stores, these reads are sequential. This means that a request touching ten feature views issues ten sequential round-trips to the store.

**Impact of feature view count on store reads**

The following table provides details on how your request configurations affect latency:

<table>
<thead>
<tr><th>Request configuration</th><th>Number of store reads</th><th>Latency impact</th></tr>
</thead>
<tbody>
<tr><td><p>10 features from 1 feature view</p></td><td><p>1</p></td><td><p>Minimal latency observed.</p></td></tr>
<tr><td><p>10 features from 5 feature views</p></td><td><p>5</p></td><td><p>Five sequential network round-trips.</p></td></tr>
<tr><td><p>10 features from 10 feature views</p></td><td><p>10</p></td><td><p>Store reads dominate latency.</p></td></tr>
</tbody>
</table>

You can merge features into a single feature view if they share the same entity key and you request them together. If you choose to split feature views, only do so when the features have different values for the following properties:

-   Entities
-   Materialization schedules
-   Data source update frequencies

    Feature services
    :   A feature service is a collection of feature references. If you use a feature service instead of listing features individually, you add only a cached registry lookup. Feature services do not increase latency. Use feature services to define stable, versioned feature sets for production models.

    Hidden store reads from on-demand feature view source dependencies
    :   When you request features from an ODFV, the server reads all dependent source feature views. This process can cause unexpected store reads, even if you do not explicitly request features from those dependent views.


The following example demonstrates hidden store reads:

```python
@on_demand_feature_view(
    sources=[driver_stats_fv, vehicle_stats_fv, request_source],
    schema=[Field(name="combined_score", dtype=Float64)],
    mode="python",
)
def combined_score(inputs: dict[str, Any]) -> dict[str, Any]:
    return {"combined_score": [d + v for d, v in zip(inputs["driver_rating"], inputs["vehicle_rating"])]}
```

Requesting only `combined_score` triggers reads from both `driver_stats_fv` and `vehicle_stats_fv`. If those feature views are already needed by other features in the same request, there is no extra cost. If they are only needed by the ODFV, these are additional hidden reads.

**Recommendations for feature view structure**

The following table shows recommendations for structuring feature views:

<table>
<thead>
<tr><th>Practice</th><th>Reason</th></tr>
</thead>
<tbody>
<tr><td><p>Colocate co-accessed features within the same feature view.</p></td><td><p>Fewer store round-trips per request.</p></td></tr>
<tr><td><p>Use feature services for production feature sets.</p></td><td><p>No added latency. Improves governance and versioning.</p></td></tr>
<tr><td><p>Reduce the number of ODFVs per request.</p></td><td><p>Each ODFV contributes to CPU-bound transformation latency.</p></td></tr>
<tr><td><p>Use <code>write_to_online_store=True</code> where appropriate.</p></td><td><p>Moves computation from serving to materialization.</p></td></tr>
<tr><td><p>Audit ODFV source dependencies.</p></td><td><p>Prevents hidden store reads.</p></td></tr>
<tr><td><p>Enable <code>track_metrics=True</code> on ODFVs during performance profiling.</p></td><td><p>Helps identify transformation bottlenecks.</p></td></tr>
</tbody>
</table>
