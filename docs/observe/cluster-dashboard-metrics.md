---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Cluster dashboard metrics {#cluster-dashboard-metrics}

The **Cluster** dashboard provides cluster administrators with an overview of infrastructure health, resource utilization, and project-level resource consumption. This dashboard is available only to cluster administrators and requires the observability stack to be enabled.

## Overview metrics {#_overview_metrics .section}

The overview section displays summary statistics for cluster health.

**Overview metrics**

<table>
<thead>
<tr><th>Metric</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p>System health</p></td><td><p>The percentage and count of healthy nodes in the cluster. A node is considered healthy when its <code>Ready</code> condition is <code>true</code>. A declining value indicates nodes under pressure or in a <code>NotReady</code> state.</p></td></tr>
<tr><td><p>Deployed models</p></td><td><p>The total number of active model deployments across the cluster. This count is derived from unique model deployments that are currently running and processing requests.</p></td></tr>
<tr><td><p>GPU utilization</p></td><td><p>The average GPU utilization percentage across all GPUs in the cluster. High utilization can indicate compute bottlenecks that affect model serving performance.</p></td></tr>
<tr><td><p>Request success rate</p></td><td><p>The percentage of successfully completed model serving requests during the selected time period. A declining success rate separates slow responses from actual failures and warrants investigation.</p></td></tr>
</tbody>
</table>

## Cluster resource overview {#_cluster_resource_overview .section}

The cluster resource overview section displays time-series charts for resource usage trends over the selected time period.

**Cluster resource overview metrics**

<table>
<thead>
<tr><th>Metric</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p>GPU utilization</p></td><td><p>Average GPU utilization across all GPUs in the cluster, displayed as a percentage over time. Use this chart to identify GPU capacity trends and plan for scaling.</p></td></tr>
<tr><td><p>Memory allocated</p></td><td><p>Total container working-set memory usage as a proportion of total node memory, displayed over time. Rising memory allocation can indicate growing workload demands or potential memory pressure.</p></td></tr>
<tr><td><p>CPU utilization</p></td><td><p>Total container CPU usage as a proportion of total allocatable CPU across all nodes, displayed over time. Use this chart to assess overall compute capacity and identify utilization trends.</p></td></tr>
<tr><td><p>Inbound traffic</p></td><td><p>Total inbound network traffic rate across all containers, displayed in bytes over time. Use this chart to monitor network load patterns associated with model serving traffic.</p></td></tr>
</tbody>
</table>

## Project resource usage {#_project_resource_usage .section}

The project resource usage section displays stacked time-series charts that compare resource usage across projects.

**Project resource usage metrics**

<table>
<thead>
<tr><th>Metric</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p>GPU utilization</p></td><td><p>GPU utilization broken down by project, displayed as a stacked chart to show each project’s contribution to total GPU usage.</p></td></tr>
<tr><td><p>CPU utilization</p></td><td><p>CPU utilization broken down by project, displayed as a stacked chart to show each project’s contribution to total CPU usage.</p></td></tr>
<tr><td><p>Memory allocated</p></td><td><p>Memory usage broken down by project, displayed as a stacked chart to show each project’s contribution to total memory usage.</p></td></tr>
</tbody>
</table>

## Cluster details {#_cluster_details .section}

The cluster details section displays cluster configuration metadata.

**Cluster details**

<table>
<thead>
<tr><th>Field</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p>Provider</p></td><td><p>The infrastructure provider for the cluster.</p></td></tr>
<tr><td><p>OpenShift version</p></td><td><p>The version of OpenShift running on the cluster.</p></td></tr>
<tr><td><p>Channel</p></td><td><p>The update channel configured for the cluster.</p></td></tr>
<tr><td><p>API server</p></td><td><p>The API server URL for the cluster.</p></td></tr>
</tbody>
</table>
