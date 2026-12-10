---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Monitor batch inference workloads {#llmd-monitoring-batch-inference}

You can monitor batch inference workloads by collecting Prometheus metrics from the batch gateway components and configuring alerts for batch processing failures.

## Prerequisites

-   The batch inference subsystem is deployed and configured. For more information, see [Configure batch inference for Distributed Inference with llm-d](../optimize/llmd-configuring-batch-inference.md).
-   You have a Prometheus-based monitoring stack configured in your cluster.

    On OpenShift, enable user workload monitoring \(UWM\) or the OpenShift AI observability stack. See [Configuring user workload monitoring](https://docs.redhat.com/en/documentation/monitoring_stack_for_red_hat_openshift/latest/html/configuring_user_workload_monitoring/index).

-   You have cluster administrator access.

## About this task

The batch gateway API server, processor, and garbage collector expose metrics that you can use to track job throughput, queue depth, processing latency, and error rates.

## Procedure

1.  Verify that the `ServiceMonitor` resource for the batch gateway API server exists:

    ```terminal
    $ oc get servicemonitors -n <batch_gateway_namespace> -l app.kubernetes.io/component=apiserver
    ```

    Replace `<batch_gateway_namespace>` with the namespace where the batch gateway is deployed.

    The `ServiceMonitor` scrapes API server metrics from port 8081. The Batch Gateway Operator creates this resource automatically during deployment. If the `ServiceMonitor` does not exist, verify that the Batch Gateway Operator deployment completed successfully.

2.  Verify that the `PodMonitor` resource for the batch processor exists:

    ```terminal
    $ oc get podmonitors -n <batch_gateway_namespace> -l app.kubernetes.io/component=processor
    ```

    The `PodMonitor` scrapes processor metrics from port 9090. The Batch Gateway Operator creates this resource automatically during deployment. If the `PodMonitor` does not exist, verify that the Batch Gateway Operator deployment completed successfully.

3.  Verify that the `PodMonitor` resource for the garbage collector exists:

    ```terminal
    $ oc get podmonitors -n <batch_gateway_namespace> -l app.kubernetes.io/component=gc
    ```

    The `PodMonitor` scrapes garbage collector metrics from port 9091. The Batch Gateway Operator creates this resource automatically during deployment. If the `PodMonitor` does not exist, verify that the Batch Gateway Operator deployment completed successfully.

    !!! note
        For PromQL queries and metric names, see the [batch gateway metrics implementation](https://github.com/opendatahub-io/batch-gateway/tree/odh-v3.5-EA2/internal) in the repository. The metric definitions are in the `apiserver/metrics/`, `processor/metrics/`, and `gc/metrics/` subdirectories.

4.  Optional: Import pre-built Grafana dashboards for batch gateway components.

    The batch gateway includes `ConfigMap` resources containing Grafana dashboard JSON definitions. Import these dashboards into your Grafana instance to visualize batch processing metrics.

    ```terminal
    $ oc get configmaps -n <batch_gateway_namespace> -l grafana_dashboard=1
    ```


## Verification

-   Verify that the `ServiceMonitor` and `PodMonitor` resources exist and that Prometheus is configured to scrape them.

<related-links>
&#10;    <link format="html" href="https://github.com/opendatahub-io/batch-gateway/tree/odh-v3.5-EA2" scope="external">&#10;      <linktext>Batch gateway repository</linktext>&#10;    </link>&#10;  
</related-links>
