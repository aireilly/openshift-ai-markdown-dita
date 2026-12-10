---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Observability dashboards overview {#observability-dashboards-overview}

Red Hat OpenShift AI provides built-in observability dashboards that display curated metrics for monitoring cluster infrastructure health and model deployment performance. The dashboards are available in the OpenShift AI console at **Observe &amp; monitor** → **Dashboard**.

The observability dashboards provide an opinionated view of the metrics that cluster administrators and non-admin users should monitor. The dashboards do not display all available Prometheus metrics. For metrics that are not included in the built-in dashboards, you can query Prometheus directly or export metrics to external observability tools.

## Available dashboards {#_available_dashboards .section}

OpenShift AI includes the following built-in dashboards:

Cluster
:   Displays cluster-wide infrastructure health, resource utilization, and capacity metrics. This dashboard is available only to cluster administrators.

Models
:   Displays model deployment performance metrics for the namespaces that the user has access to. Users can filter by project and model deployment.

Usage
:   Displays Models-as-a-Service token consumption, request counts, and rate-limit violations across subscriptions and users. See the Additional resources section for more information about *Models-as-a-Service observability*.

LLM Traffic
:   Displays cluster-level request health indicators for Distributed Inference with llm-d deployments, including request rate, error rate, and token consumption. See the Additional resources section for more information about *Distributed Inference with llm-d observability*.

LLM Performance
:   Displays latency and cache diagnostics for Distributed Inference with llm-d deployments, including time to first token percentiles, inter-token latency, and KV cache hit rate. See the Additional resources section for more information about *Distributed Inference with llm-d observability*.

LLM Utilization
:   Displays per-replica resource consumption for Distributed Inference with llm-d deployments, including GPU utilization, memory utilization, and request queue depth. See the Additional resources section for more information about *Distributed Inference with llm-d observability*.

## Dashboard access {#_dashboard_access .section}

Dashboard access is automatic and based on user permissions:

-   Cluster administrators can view the **Cluster** tab and the **Models** tab with metrics across all projects.
-   Non-admin users can view the **Models** tab with metrics scoped to the namespaces they have access to. The **Cluster** tab is not available to non-admin users.

No additional role-based access control \(RBAC\) configuration is required. The dashboards use the user’s authentication token to determine which namespaces and metrics are visible.

## Dashboard controls {#_dashboard_controls .section}

All dashboards provide the following global controls:

Time range selector
:   Select a time period to display metrics for a specific duration.

Auto-refresh
:   Enable automatic refresh to keep dashboard metrics current.

Project filter
:   Filter metrics by project. Cluster administrators can select from all projects. Non-admin users see only their accessible projects.

## Additional resources

-   [View the Models-as-a-Service observability dashboard](../configure/view-maas-observability-dashboard.md)
-   [Built-in observability dashboards for llm-d deployments](llmd-observability-dashboards-overview.md)
