---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Metrics beyond the built-in dashboards {#accessing-metrics-beyond-built-in-dashboards}

The built-in observability dashboards in OpenShift AI display a curated subset of the available Prometheus metrics. If you need metrics that are not included in the built-in dashboards, you can access Prometheus directly or export metrics to external observability tools.

## Query Prometheus directly {#_query_prometheus_directly .section}

You can query the full set of available Prometheus metrics through the OpenShift web console. To access Prometheus metrics, navigate to **Observe** → **Metrics** in the OpenShift web console and enter PromQL queries to retrieve specific metrics.

The following Prometheus metric prefixes are relevant to OpenShift AI model serving:

`kserve_vllm:*`
:   Metrics from vLLM model serving runtimes, including request counts, latency histograms, token counts, and queue depth.

`accelerator_gpu_utilization`
:   GPU utilization metrics from the DCGM Exporter.

`container_*`
:   Container-level resource metrics, including CPU and memory usage.

`kube_*`
:   Kubernetes resource metrics, including node status, resource quotas, and pod health.

## Export metrics to external tools {#_export_metrics_to_external_tools .section}

You can export OpenShift AI metrics to external observability platforms such as Grafana or any OpenTelemetry-compatible backend. With external tools, you can create custom dashboards that combine OpenShift AI metrics with data from other systems.

## Additional resources

-   [Exporting metrics to external observability tools](exporting-metrics-to-external-observability-tools.dita)
