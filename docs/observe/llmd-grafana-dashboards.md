---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Import Grafana dashboards for llm-d {#llmd-grafana-dashboards}

You can import community Grafana dashboards to get a baseline monitoring view of your Distributed Inference with llm-d deployments.

## Prerequisites

-   You have a Grafana instance deployed and connected to a Prometheus data source that collects llm-d metrics. Grafana is not included with OpenShift. You must deploy Grafana separately, for example, by using the Grafana community Operator.
-   Metrics collection is enabled for your Distributed Inference with llm-d deployment.

## About this task

The dashboards provide prebuilt visualizations for vLLM performance, failure and saturation indicators, diagnostic drill-downs, KV cache performance, and prefill/decode disaggregation metrics.

!!! note
    On OpenShift with the Cluster Observability Operator installed, built-in observability dashboards appear automatically in the OpenShift AI **Observe and Monitor** section without a separate Grafana instance. The community Grafana dashboards described in this procedure remain available for non-OpenShift Kubernetes platforms, environments where Grafana is already deployed, or when you need supplementary diagnostic views beyond the built-in panels.

## Procedure

1.  Download the community Grafana dashboard JSON files from the llm-d project.

    The following dashboards are available:

    llm-d vLLM Overview
    :   General vLLM metrics overview for monitoring llm-d inference servers. Download from [llm-d-vllm-overview.json](https://github.com/llm-d/llm-d/blob/main/guides/recipes/observability/grafana/dashboards/llm-d-vllm-overview.json).

    llm-d Failure and Saturation Indicators
    :   Key failure and saturation indicators for identifying system issues and capacity constraints. Download from [llm-d-failure-saturation-dashboard.json](https://github.com/llm-d/llm-d/blob/main/guides/recipes/observability/grafana/dashboards/llm-d-failure-saturation-dashboard.json).

    llm-d Diagnostic Drill-Down
    :   Detailed diagnostic metrics for investigating performance issues. Download from [llm-d-diagnostic-drilldown-dashboard.json](https://github.com/llm-d/llm-d/blob/main/guides/recipes/observability/grafana/dashboards/llm-d-diagnostic-drilldown-dashboard.json).

    llm-d Performance Dashboard
    :   Performance metrics including KV cache usage. Download from [llm-d-performance-kv-cache.json](https://github.com/llm-d/llm-d/blob/main/guides/recipes/observability/grafana/dashboards/llm-d-performance-kv-cache.json).

    P/D Coordinator Metrics
    :   Prefill/decode disaggregation performance metrics, including vLLM end-to-end latency, prefill duration, decode duration, and phase breakdown. Download from [llm-d-pd-coordinator-metrics.json](https://github.com/llm-d/llm-d/blob/main/guides/recipes/observability/grafana/dashboards/llm-d-pd-coordinator-metrics.json).

    WVA Operational Dashboard
    :   Operational metrics for the workload variant autoscaler \(WVA\) controller, including models processed and optimization cycle duration. Download from [operational-dashboard.json](https://github.com/red-hat-data-services/workload-variant-autoscaler/blob/rhoai-3.5/deploy/grafana/operational-dashboard.json).

2.  In the Grafana web interface, navigate to **Dashboards** &gt; **New** &gt; **Import**.

3.  Upload a dashboard JSON file or paste the JSON content into the import dialog.

4.  Select the Prometheus data source that collects metrics from your llm-d deployment.

5.  Click **Import** to create the dashboard.

6.  Repeat the import process for each dashboard JSON file.

7.  After you import the WVA Operational Dashboard, configure the following settings:

    -   Under **Datasource**, select the Prometheus data source that collects WVA metrics.
    -   Under **namespace\_label**, leave the value set to `exported_namespace`.

        For more information about namespace labels in WVA metrics, see [Understanding namespace labels in metrics](https://github.com/red-hat-data-services/workload-variant-autoscaler/blob/rhoai-3.5/docs/user-guide/monitoring.md#understanding-namespace-labels-in-metrics).


## Verification

-   Navigate to a newly imported dashboard and verify that the panels display data from your llm-d deployment. If a "No data" message is displayed, verify that the Prometheus data source is correctly configured and that a cluster administrator has enabled user workload monitoring or the OpenShift AI observability stack. On non-OpenShift platforms, verify that Prometheus scrape targets are configured for your llm-d namespace.

!!! note
    In disconnected environments, download the dashboard JSON files from a connected network and transfer them to a workstation with access to the Grafana instance. The dashboards do not reference external data sources, so they function in disconnected environments after Prometheus and Grafana are available.
