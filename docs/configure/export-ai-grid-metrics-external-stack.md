---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Export aggregated metrics to an external observability stack {#export-ai-grid-metrics-external-stack}

Forward hub-aggregated metrics to your own monitoring infrastructure by using Prometheus remote-write, Prometheus federation, or OTLP export.

## Prerequisites

You are a hub cluster administrator, and cross-cluster metrics aggregation is working on the hub.

You have an external metrics system that accepts remote-write, Prometheus federation scrapes, or OTLP.

## About this task

The hub exposes aggregated metrics through a Prometheus-compatible query endpoint. All export paths preserve the attribution labels, so metrics remain queryable by cluster, organization, model, subscription, and user in your own system. Choose one of the following approaches:

-   **Remote-write:** configure the hub to push metrics to your endpoint. Use this when your system can receive remote-write and you want continuous delivery.

-   **Federation:** configure your Prometheus to scrape the hub query endpoint. Use this when your system initiates collection.

-   **OTLP export:** configure the OpenTelemetry Collector on the hub with an OTLP exporter that pushes metrics to your OpenTelemetry-native backend.


## Procedure

1.  Obtain the hub query endpoint and credentials from your RHACM multicluster observability configuration.

2.  Configure your chosen export path.

    For remote-write or federation, use the remote-write or scrape settings of the hub-level store that RHACM manages. For OTLP, add an OTLP exporter to the hub collector configuration. Use TLS for all transport.

3.  Verify that metrics arrive in your external system with attribution labels preserved.

    Query your system for a recent inference metric and confirm that the `cluster_id`, `organization_id`, model, and subscription labels are present and populated.


## Verification

Aggregated metrics flow to your own observability stack with cluster, organization, model, subscription, and user attribution preserved.

## Additional resources

-   [Cross-cluster observability](cross-cluster-observability-overview.md)
-   [Monitor fleet health and usage](monitor-ai-grid-fleet-and-model-usage.md)
