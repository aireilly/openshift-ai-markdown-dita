---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Models dashboard metrics {#models-dashboard-metrics}

The **Models** dashboard displays model deployment performance metrics, including a deployments inventory table and time-series performance charts.

All users can view this dashboard, with metrics scoped to the namespaces they have access to. The observability stack must be enabled by a cluster administrator to view this dashboard.

## Model deployments table {#_model_deployments_table .section}

The model deployments table displays an inventory of model deployments with real-time performance and resource information. You can sort the table by clicking column headers and use pagination to browse results.

**Model deployments table columns**

<table>
<thead>
<tr><th>Column</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p>Model deployment</p></td><td><p>The name of the model deployment.</p></td></tr>
<tr><td><p>Project</p></td><td><p>The namespace where the model is deployed.</p></td></tr>
<tr><td><p>Total requests</p></td><td><p>The total count of successfully completed inference requests during the selected time period.</p></td></tr>
<tr><td><p>P90 E2E request latency</p></td><td><p>The 90th percentile end-to-end latency of a request, from when it is received to when it completes. A rising value indicates slower response times for users.</p></td></tr>
<tr><td><p>Error rate</p></td><td><p>The percentage of requests that failed due to errors or aborts during the selected time period. Use this metric to distinguish between slow responses and actual failures.</p></td></tr>
<tr><td><p>GPU utilization</p></td><td><p>The GPU utilization percentage attributed to the model deployment. High utilization can indicate a bottleneck that affects latency and throughput.</p></td></tr>
<tr><td><p>CPU usage (cores)</p></td><td><p>The CPU consumption of the model deployment in cores.</p></td></tr>
<tr><td><p>CPU quota utilization</p></td><td><p>The CPU usage of the model deployment as a percentage of the namespace CPU quota.</p></td></tr>
</tbody>
</table>

## Performance metrics {#_performance_metrics .section}

The performance metrics section displays time-series charts for monitoring model serving health, latency, throughput, and scaling signals.

**Performance metrics**

<table>
<thead>
<tr><th>Metric</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p>Request queue length</p></td><td><p>The current number of requests waiting in the queue for processing. This is the earliest saturation indicator; an increasing queue length typically precedes latency degradation.</p></td></tr>
<tr><td><p>Replica count</p></td><td><p>The number of running replicas serving each model deployment. Changes in replica count indicate autoscaling reactions to load changes.</p></td></tr>
<tr><td><p>P90 E2E request latency</p></td><td><p>The 90th percentile end-to-end latency of a request, from when it is received to when it completes. This is the primary user-visible experience metric.</p></td></tr>
<tr><td><p>P90 Time to first token (TTFT)</p></td><td><p>The 90th percentile latency from request start until the first output token is generated. This LLM-specific responsiveness metric often degrades before overall latency increases, making it an early warning signal for performance issues.</p></td></tr>
<tr><td><p>Token throughput (tokens/sec)</p></td><td><p>The combined rate of prompt tokens processed and generation tokens produced per second. Prompt tokens represent input tokens processed by the model; generation tokens represent output tokens produced. Use this metric to measure model and runtime processing speed.</p></td></tr>
<tr><td><p>Request success rate (requests/sec)</p></td><td><p>The rate of successfully completed requests per second. Successful requests are those that completed with a <code>length</code> or <code>stop</code> finish reason.</p></td></tr>
</tbody>
</table>

## Response time distribution {#_response_time_distribution .section}

The response time distribution section displays a bar chart that categorizes requests by response time, providing a quick view of overall request performance.

**Response time categories**

<table>
<thead>
<tr><th>Category</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p>Fast &lt;1s</p></td><td><p>Requests that completed in less than 1 second.</p></td></tr>
<tr><td><p>Acceptable 1-5s</p></td><td><p>Requests that completed between 1 and 5 seconds.</p></td></tr>
<tr><td><p>Slow 5-30s</p></td><td><p>Requests that completed between 5 and 30 seconds.</p></td></tr>
<tr><td><p>Degraded &gt;30s</p></td><td><p>Requests that took longer than 30 seconds to complete.</p></td></tr>
</tbody>
</table>

## Filters {#_filters .section}

In addition to the global time range and auto-refresh controls, the Models dashboard provides the following filters:

Model deployment
:   Filter performance metrics by one or more model deployments. You can select multiple deployments to compare metrics side by side.

Project
:   Filter metrics by project.

    -   Cluster administrators can select from all projects or filter by a specific project.
    -   Non-admin users see only the namespaces they have access to. The project filter is automatically scoped to accessible namespaces.
