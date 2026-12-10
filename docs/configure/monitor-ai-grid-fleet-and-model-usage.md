---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Monitor fleet health and usage {#monitor-ai-grid-fleet-and-model-usage}

Review fleet health, model performance, and organization usage from the hub in the provider console.

## Prerequisites

You are signed in to the provider console as a provider.

The hub cluster runs Red Hat Advanced Cluster Management for Kubernetes with multicluster observability enabled. OpenShift AI does not install or manage Red Hat Advanced Cluster Management for Kubernetes.

A hub administrator configured a Perses endpoint and project for the console by setting the `console.perses.url` and `console.perses.project` Helm values.

GPU-equipped sites have the NVIDIA GPU Operator with the DCGM exporter installed.

Sites are configured to forward inference usage logs to the hub, and MaaS telemetry captures organization and user identity.

## About this task

The **Monitoring** page shows one tab for each Perses dashboard the hub publishes: **Cluster**, **Models**, and **Usage**.

Cluster and model metrics come from the hub's aggregated monitoring store and update at the collection interval configured for the hub, which is five minutes in the default configuration. Usage comes from usage logs and can lag behind the metrics.

If the page reports that monitoring is not set up, ask your hub administrator to configure the console Helm values. If a tab is missing, the hub has no dashboard of that type.

## Procedure

1.  Open the provider console and select **Monitoring**.

2.  Select the **Cluster** tab and set the cluster and project filters.

    The overview shows nodes, deployed models, GPU utilization, and request success rate. The charts show GPU utilization, memory allocated, CPU utilization, and inbound traffic over time. The cluster details panel shows the selected cluster's provider, OpenShift version, and API server.

3.  Review the gateway and MaaS service health panels on the same tab.

    Gateways reporting shows how many grid gateways report to the hub. Backends unreachable and candidates without a route identify serving backends the grid cannot use. Load reading fetch success rate shows whether routing can read current load data. The MaaS service health panels show API availability, error rate, database replication lag, database read fallbacks, P90 request latency, controller reconciliation errors, and request rejections.

4.  Select the **Models** tab, then filter by cluster, organization, project, or model deployment.

    The model deployments table lists each deployment with its current values. The performance panels show request queue length, replica count, P90 end-to-end request latency, P90 time to first token, token throughput, request success rate, and the response time distribution.

5.  Select the **Usage** tab, then filter by cluster, organization, user, subscription, model, or API key.

6.  Select **View by** and the time period you want to review.

    You can group usage by model, by subscription, or by API key. The organization filter lists organization names and filters by organization ID.

7.  Review the usage totals, then read the token consumption chart and the usage breakdown.

    Totals include total tokens, total requests, total rate-limited requests, success rate, and active users. The table breaks usage down by user, model, subscription, and API key.

8.  When a panel shows no data or an unexpected value, check the site's own MaaS, OpenShift, and model-serving tools, then confirm that the hub collects data from that site.


## Verification

You have a view of fleet health, per-model performance, and per-organization consumption from one hub. A dashboard includes only the sites and data that reach the hub, and a panel shows no data instead of an estimate when data is missing.

These dashboards report aggregate state. They do not confirm that a specific request succeeded; use the site's own tools for local deployment and inference detail.

## Next steps

To review the limits that apply to monitoring and usage data, see [Known limits](ai-grid-known-limits_3-6.md).

## Additional resources

-   [Review readiness and publication status](operate-ai-grid-model-access.md)
-   [Roles and responsibilities](ai-grid-governance-overview_3-6.md)
