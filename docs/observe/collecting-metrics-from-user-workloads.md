---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Collect metrics from user workloads {#collecting-metrics-from-user-workloads}

After a cluster administrator enables the observability stack in your cluster, metric collection becomes available but is not automatically active for all deployed workloads. The monitoring system relies on a specific label to identify which pods Prometheus should scrape for metrics.

## Prerequisites

-   A cluster administrator has enabled the observability stack as described in *Enabling the observability stack*.
-   You have OpenShift AI administrator privileges or you are the project owner.
-   You have deployed a workload that exposes a `/metrics` endpoint, such as a workbench server or model service pod.
-   You have access to the project where the workload is running.
-   **Optional**create a Network Policy to allow data to be scraped by Prometheus using `denyAll`.

## About this task

To include a workload, such as a user-created workbench, training job, or inference service, in the centralized observability stack, add the label `monitoring.opendatahub.io/scrape=true` to the pod template in the workload’s deployment configuration. This ensures that all pods created by the deployment include the label and are automatically scraped by Prometheus.

!!! note
    Apply the `monitoring.opendatahub.io/scrape=true` label only to workloads that expose metrics and that you want the observability stack to monitor. Do not add this label to operator-managed workloads, because the operator might overwrite or remove it during reconciliation.

## Procedure

1.  Log in to the OpenShift web console as a cluster administrator or project owner.

2.  Click **Workloads** → **Deployments**.

3.  In the **Project** list at the top of the page, select the project where your workload is deployed.

4.  Identify the deployment that you want to collect metrics from and click its name.

5.  On the **Deployment details** page, click the **YAML** tab.

6.  In the YAML editor, add the required label under the `spec.template.metadata.labels` section, as shown in the following example:

    ```yaml
    apiVersion: apps/v1
    kind: Deployment
    metadata:
      name: <example_name>
      namespace: <example_namespace>
    spec:
      template:
        metadata:
          labels:
            monitoring.opendatahub.io/scrape: 'true'
    # ...
    ```

7.  Click **Save**.

    OpenShift automatically rolls out a new ReplicaSet and pods with the updated label. When the new pods start, the observability stack begins scraping their metrics.


## Verification

Verify that metrics are being collected by accessing the Prometheus instance deployed by OpenShift AI.

1.  Access Prometheus by using a route:
    1.  In the OpenShift web console, click **Networking** → **Routes**.
    2.  From the project list, select **redhat-ods-monitoring**.
    3.  Locate the route associated with the Prometheus service, such as `data-science-prometheus-route`.
    4.  Click the **Location** URL to open the Prometheus web console.
2.  Alternatively, access Prometheus locally by using port forwarding:
    1.  List the Prometheus pods:

        ```terminal
        $ oc get pods -n redhat-ods-monitoring -l prometheus=data-science-monitoringstack
        ```

    2.  Start port forwarding:

        ```terminal
        $ oc port-forward __<prometheus-pod-name>__ 9090:9090 -n redhat-ods-monitoring
        ```

    3.  In a web browser, open the following URL:

        ```terminal
        http://localhost:9090
        ```

3.  In the Prometheus web console, search for a metric exposed by your workload.

    If the label is applied correctly and the workload exposes metrics, the metrics appear in the Prometheus instance deployed by OpenShift AI.
