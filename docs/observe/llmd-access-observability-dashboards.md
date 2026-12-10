---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Access llm-d observability dashboards {#llmd-access-observability-dashboards}

When your llm-d deployment shows unexpected behavior or performance degradation, access the built-in observability dashboards to diagnose the root cause using traffic, performance, and utilization metrics.

## Prerequisites

-   You have installed the Cluster Observability Operator \(COO\) from OperatorHub. For more information, see [Installing the Cluster Observability Operator](https://docs.redhat.com/en/documentation/red_hat_openshift_cluster_observability_operator/1-latest/html/installing_red_hat_openshift_cluster_observability_operator/installing-cluster-observability-operators).
-   If your COO version is earlier than 1.5, verify that you have cluster administrator privileges. COO 1.5 or later does not require administrator privileges.
-   You have enabled the observability dashboard in OpenShift AI. For more information, see [Enable the observability dashboard in the UI](enabling-observability-dashboard-ui.md).
-   You have at least one `LLMInferenceService` deployed and serving traffic.
-   You have enabled metrics collection for your Distributed Inference with llm-d deployment.

## Procedure

1.  Verify that COO is installed:

    ```terminal
    $ oc get subscription cluster-observability-operator -n openshift-cluster-observability-operator
    ```

2.  Verify that the Perses server is running:

    ```terminal
    $ oc get pods -n openshift-cluster-observability-operator -l app.kubernetes.io/name=perses
    ```

3.  Log in to the OpenShift AI dashboard as a cluster administrator.

4.  Click **Observe &amp; Monitor** → **Dashboard**.

5.  From the namespace filter, select the namespace where your Distributed Inference with llm-d deployment is running.

6.  From the model name filter, select a specific model or leave as **All** to view data for all models.

7.  Adjust the time range as needed for your investigation window.

8.  Use the drill-down investigation workflow to diagnose issues:

    1.  In the **LLM Traffic** dashboard, review request rate, error rate, and token throughput to identify anomalies.

    2.  In the **LLM Performance** dashboard, review time to first token \(TTFT\) percentiles, inter-token latency, and KV cache hit rate to diagnose latency issues.

    3.  In the **LLM Utilization** dashboard, review per-replica GPU, CPU, memory, and KV cache utilization to identify resource bottlenecks.

9.  For more information about queries, see [PromQL queries for llm-d monitoring](llmd-example-promql-queries.md).


## Verification

-   All three dashboards display data for the selected namespace: LLM Traffic, LLM Performance, and LLM Utilization.
-   If the panels on the dashboards show `No data`, verify the following conditions:
    -   Metrics collection is active for your Distributed Inference with llm-d deployment.
    -   The correct namespace is selected.
    -   Your `LLMInferenceService` is actively serving requests.

        !!! note
            If the **Error Rate** panel shows `No data` but other panels display data, no errors have occurred. This is expected behavior.
