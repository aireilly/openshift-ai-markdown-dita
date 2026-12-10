---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Cross-cluster observability {#cross-cluster-observability-overview}

Aggregate platform, model-serving, GPU, and usage metrics from every site at the hub cluster so you can query fleet-wide data from one endpoint, once the prerequisites are met.

In a single-cluster deployment, the OpenShift AI monitoring stack collects metrics, traces, and logs for that cluster only. In an AI grid, each site continues to run its own monitoring stack. The observability layer additionally forwards a selected set of metrics and inference usage logs to the hub cluster, where they are stored in an aggregated, queryable form.

## What gets aggregated {#how-it-fits-together .section}

-   **Metrics collection at each site.** The OpenTelemetry Collector that the OpenShift AI observability module deploys scrapes platform and model-serving metrics and attaches attribution labels before the metrics leave the site.
-   **Hub-level aggregation.** Red Hat Advanced Cluster Management for Kubernetes \(RHACM\) with multicluster observability collects metrics from sites into a hub-level store that you can query through a Prometheus-compatible endpoint.
-   **Usage-log collection.** The MaaS gateway emits a structured inference usage log over OTLP. The usage-log collector enriches each record with site identity, and the logs are stored on the hub for organization-scoped queries.
-   **GPU metrics.** On sites with the NVIDIA GPU Operator installed, DCGM exporter metrics are collected and queryable from the hub.

## Attribution survives aggregation {#attribution .section}

MaaS and inference metrics carry labels for the originating cluster \(`cluster_id`\), the organization that owns the request \(`organization_id`\), the model, and the subscription. When user capture is enabled, the metrics also carry the requesting user \(`user_id`\). You can therefore determine which site served a request and which organization and user it belongs to.

Access to aggregated data is role-scoped and depends on the dashboard you use. In the provider console, the provider can query metrics across all sites. In the MaaS Portal, an organization administrator can query usage for their own organization only, and an organization user sees only their own usage. A read proxy enforces this by injecting the caller's organization and user identity into every query; an account without an organization identity is not included in these views. In the OpenShift AI dashboard, the all-users **Usage** view is available only to cluster administrators, and other users, including the OpenShift AI administrator role, see **My Usage** only.

In a single-cluster deployment, usage dashboards can show data for both OpenShift accounts and organization single sign-on accounts. On a grid site, usage is read from the hub through the MaaS API; only an account with an organization identity can read usage there, and a local OpenShift account can call models but cannot read token usage.

## Prerequisites {#prerequisites .section}

OpenShift AI does not install or manage the external dependencies for cross-cluster observability. Before sites can report metrics and usage logs to the hub, confirm the following.

Red Hat Advanced Cluster Management for Kubernetes
:   Installed on the hub cluster with the `MulticlusterObservability` resource enabled. RHACM provides the hub-level metric store and the aggregation pipeline from the sites. OpenShift AI does not install, configure, or manage RHACM. Without multicluster observability on the hub, cross-cluster metrics are unavailable.

OpenShift AI observability module
:   Enabled on every site, with the OpenTelemetry Operator installed. The module deploys the collectors that scrape metrics and usage logs and forward them to the hub.

NVIDIA GPU Operator
:   Installed on GPU-equipped sites with the DCGM exporter enabled. GPU utilization metrics come from the DCGM exporter; on sites without it, GPU metrics are unavailable at the hub but other metrics are unaffected.

Hub usage-log storage
:   A LokiStack or compatible OTLP log store on the hub, configured to index the `organization_id` and `user_id` attributes on received usage logs. Without these indexes, identity-scoped usage queries return no results.

Console dashboard endpoint
:   To view monitoring dashboards in the provider console, a hub administrator must configure the `console.perses.url` and `console.perses.project` Helm values.

When a prerequisite is missing, OpenShift AI reports a degraded observability status rather than a failure, and single-cluster monitoring on each site continues to work unchanged. Metric retention and collection intervals at the hub are controlled by your RHACM multicluster observability settings, not by OpenShift AI.

!!! note
    Cross-cluster metrics and usage logs are available in this release. Aggregation of distributed traces and of general cluster logs across sites is not; those are planned for a later release.

## Additional resources

-   [Monitor fleet health and usage](monitor-ai-grid-fleet-and-model-usage.md)
-   [Configure usage-log forwarding to the hub](configure-usage-log-forwarding-ai-grid.md)
-   [Export aggregated metrics to an external observability stack](export-ai-grid-metrics-external-stack.md)
