---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Feature Store monitoring reference {#feature-store-monitoring-reference}

Feature Store exposes Prometheus metrics for feature server performance, online store operations, materialization pipelines, and feature freshness.

## Enabling metrics {#_enabling_metrics .section}

If you run Feast on Kubernetes with the Feast Operator, set the `metrics: true` parameter on the online store server. The operator appends `--metrics` to the serve command and exposes port 8000 as the metrics port on the Service. When the Prometheus Operator is installed on your cluster, the operator automatically creates a service monitor resource for metric discovery. If the `monitoring.coreos.com` API group is not available, service monitor creation is skipped.

```yaml
apiVersion: feast.dev/v1
kind: FeatureStore
metadata:
  name: production-feature-store
  labels:
    feature-store-ui: enabled
spec:
  feastProject: my_project
  services:
    onlineStore:
      server:
        metrics: true
```

## Python feature server available metrics {#_python_feature_server_available_metrics .section}

Feature Store exposes the following Prometheus metrics:

<table>
<thead>
<tr><th>Metric</th><th>Type</th><th>Labels</th><th>Category</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p>feast_feature_server_cpu_usage</p></td><td><p>Gauge</p></td><td><p>—</p></td><td><p>resource</p></td><td><p>Process CPU usage %</p></td></tr>
<tr><td><p>feast_feature_server_memory_usage</p></td><td><p>Gauge</p></td><td><p>—</p></td><td><p>resource</p></td><td><p>Process memory usage %</p></td></tr>
<tr><td><p>feast_feature_server_request_total</p></td><td><p>Counter</p></td><td><p>endpoint, status</p></td><td><p>request</p></td><td><p>Total requests per endpoint</p></td></tr>
<tr><td><p>feast_feature_server_request_latency_seconds</p></td><td><p>Histogram</p></td><td><p>endpoint, feature_count, feature_view_count</p></td><td><p>request</p></td><td><p>Request latency with p50/p95/p99 support</p></td></tr>
<tr><td><p>feast_online_features_request_total</p></td><td><p>Counter</p></td><td><p>—</p></td><td><p>online_features</p></td><td><p>Total online feature retrieval requests</p></td></tr>
<tr><td><p>feast_online_features_entity_count</p></td><td><p>Histogram</p></td><td><p>—</p></td><td><p>online_features</p></td><td><p>Entity rows per online feature request</p></td></tr>
<tr><td><p>feast_feature_server_online_store_read_duration_seconds</p></td><td><p>Histogram</p></td><td><p>—</p></td><td><p>online_features</p></td><td><p>Online store read phase duration (sync and async)</p></td></tr>
<tr><td><p>feast_feature_server_transformation_duration_seconds</p></td><td><p>Histogram</p></td><td><p>odfv_name, mode</p></td><td><p>online_features</p></td><td><p>ODFV read-path transformation duration (requires track_metrics=True on the ODFV)</p></td></tr>
<tr><td><p>feast_feature_server_write_transformation_duration_seconds</p></td><td><p>Histogram</p></td><td><p>odfv_name, mode</p></td><td><p>online_features</p></td><td><p>ODFV write-path transformation duration (requires track_metrics=True on the ODFV)</p></td></tr>
<tr><td><p>feast_push_request_total</p></td><td><p>Counter</p></td><td><p>push_source, mode</p></td><td><p>push</p></td><td><p>Push requests by source and mode</p></td></tr>
<tr><td><p>feast_materialization_result_total</p></td><td><p>Counter</p></td><td><p>feature_view, status</p></td><td><p>materialization</p></td><td><p>Materialization runs (success/failure)</p></td></tr>
<tr><td><p>feast_materialization_duration_seconds</p></td><td><p>Histogram</p></td><td><p>feature_view</p></td><td><p>materialization</p></td><td><p>Materialization duration per feature view</p></td></tr>
<tr><td><p>feast_feature_freshness_seconds</p></td><td><p>Gauge</p></td><td><p>feature_view, project</p></td><td><p>freshness</p></td><td><p>Seconds since last materialization</p></td></tr>
</tbody>
</table>

## Additional resources

-   [Prometheus configuration documentation](https://prometheus.io/docs/prometheus/latest/configuration/configuration/)
-   [Prometheus Operator API reference](https://prometheus-operator.dev/docs/api-reference/api/)
