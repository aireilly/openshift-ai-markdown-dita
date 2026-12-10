---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Install and configure the observability stack with Helm {#install-observability-dependencies-with-helm}

Use the Red Hat AI Helm chart to install observability dependencies and enable or configure the observability stack for your selected capabilities.

## Prerequisites

-   You have cluster administrator access to the target OpenShift cluster and are logged in with the OpenShift CLI.
-   You have installed Helm.
-   You have Git and network access to clone the `odh-gitops` repository.
-   You have selected the observability capabilities that you want to install.
-   For built-in metrics storage, or built-in trace storage with the `pv` backend, your cluster has a default StorageClass that can provision persistent volume claims \(PVCs\) of the selected sizes.
-   For built-in log storage, you have an S3 credentials secret in the monitoring namespace.
-   For external export, you have the destination endpoints and their connection requirements.

!!! tip
    If you manage cluster configuration with Red Hat OpenShift GitOps, which is based on Argo CD, you can deploy this chart and values file through it instead of running the Helm commands in this procedure. The chart and values are the same. You can use another GitOps tool, such as Flux, in the same way.

## About this task

Administrators configure the observability stack by setting Helm chart values that write to the `DataScienceClusterInitialization` \(DSCI\) resource's `spec.monitoring` field. The `odh-observability` Operator reconciles the underlying `Monitoring` custom resource \(`services.platform.opendatahub.io/v1alpha1`\) from this configuration.

This procedure uses the `rhai-on-openshift-chart` Helm chart from the `odh-gitops` repository. The chart installs the dependency Operators through Operator Lifecycle Manager \(OLM\), which Red Hat OpenShift AI does not install or upgrade for you. It also installs the Red Hat OpenShift AI Operator and then creates the DSCI, `DataScienceCluster` \(DSC\), and monitoring resources. It is the full end-to-end Helm path; this procedure does not use the repository's Kustomize manifests.

The examples cover an all built-in deployment with logs, built-in metrics and tracing without logs, built-in metrics only, external metrics and traces, and no platform observability. The storage sizes, retention periods, and S3 values shown are examples.

## Procedure

1.  Clone the `odh-gitops` repository at the branch for your release:

    ```bash
    git clone --branch rhoai-3.6 https://github.com/red-hat-data-services/odh-gitops.git
    cd odh-gitops
    ```

    The chart is in `charts/rhai-on-openshift-chart`.

2.  Create a file named `observability-values.yaml` with the configuration that matches your requirements. Choose one of the following examples.

    **All built-in with logs**

    ```yaml
    components:
      dashboard:
        dsc:
          standard:
            managementState: Managed
    services:
      monitoring:
        dependencies:
          certManager: true
          clusterObservability: true
          opentelemetry: true
          tempo: true
          loki: true
        dsci:
          managementState: Managed
          metrics:
            storage:
              size: 5Gi
              retention: 90d
          traces:
            sampleRatio: "0.1"
            storage:
              backend: pv
              size: 5Gi
              retention: 2160h
          logs:
            storage:
              type: s3
              secretName: rhoai-logs-s3
              credentialMode: static
              storageClassName: gp3-csi
            inferenceNamespaces: []
    ```

    Replace the S3 values with your log storage. Add the namespaces whose application logs you want to forward to `inferenceNamespaces`. For built-in usage logs instead of cluster log forwarding, use `usageLogs` instead of `logs`.

    **Built-in metrics and tracing without logs**

    ```yaml
    components:
      dashboard:
        dsc:
          standard:
            managementState: Managed
    services:
      monitoring:
        dependencies:
          certManager: true
          clusterObservability: true
          opentelemetry: true
          tempo: true
          loki: false
        dsci:
          managementState: Managed
          metrics:
            storage:
              size: 5Gi
              retention: 90d
          traces:
            sampleRatio: "0.1"
            storage:
              backend: pv
              size: 5Gi
              retention: 2160h
    ```

    **Built-in metrics only**

    ```yaml
    components:
      dashboard:
        dsc:
          standard:
            managementState: Managed
    services:
      monitoring:
        dependencies:
          certManager: true
          clusterObservability: true
          opentelemetry: true
          tempo: false
          loki: false
        dsci:
          managementState: Managed
          metrics:
            storage:
              size: 10Gi
              retention: 30d
    ```

    A metrics-only configuration does not deploy Tempo.

    **External metrics and traces**

    ```yaml
    components:
      dashboard:
        dsc:
          standard:
            managementState: Managed
    services:
      monitoring:
        dependencies:
          certManager: true
          clusterObservability: false
          opentelemetry: true
          tempo: false
          loki: false
        dsci:
          managementState: Managed
          metrics:
            exporters:
              otlp/external:
                endpoint: https://metrics.example.com:4317
                tls:
                  insecure: false
          traces:
            exporters:
              otlp/external:
                endpoint: https://traces.example.com:4317
    ```

    Replace the example endpoints with your destinations. OTLP endpoints typically use port 4317 \(gRPC\) or 4318 \(HTTP\). This example does not configure destination-specific authentication or custom certificate trust.

    **No platform observability**

    ```yaml
    components:
      dashboard:
        dsc:
          standard:
            managementState: Managed
    services:
      monitoring:
        dependencies:
          certManager: true
          clusterObservability: false
          opentelemetry: false
          tempo: false
          loki: false
        dsci:
          managementState: Removed
    ```

    This example selects no platform observability for installation. It is not an uninstall or migration procedure.

3.  Install the chart. The first run creates the OLM subscriptions for the Red Hat OpenShift AI Operator and the dependency Operators:

    ```bash
    helm upgrade --install rhoai ./charts/rhai-on-openshift-chart \
      -n rhoai-gitops --create-namespace \
      --set operator.type=rhoai \
      -f observability-values.yaml
    ```

4.  Run the same command again after the Operators and their custom resource definitions are available, so that the chart can create the DSCI, DSC, and monitoring resources. The chart's documented flow repeats the install until the CRs are created:

    ```bash
    for i in {1..5}; do
      helm upgrade --install rhoai ./charts/rhai-on-openshift-chart \
        -n rhoai-gitops --create-namespace \
        --set operator.type=rhoai \
        -f observability-values.yaml
      sleep 60
    done
    ```

    The first run installs the Operators through OLM and skips the custom resources because their CRDs do not exist yet. Later runs create the custom resources once the CRDs are available, and further runs are idempotent.

5.  Verify that the Red Hat OpenShift AI Operator and every dependency required by your configuration have installed successfully:

    ```bash
    oc get csv -A
    ```

    Confirm that the relevant ClusterServiceVersion resources have a status of `Succeeded`. Dependencies can be installed in different namespaces.


## Verification

Verify the selected configuration:

-   Inspect the monitoring configuration:

    ```bash
    oc get dsci default-dsci -o yaml
    ```

    Confirm that `spec.monitoring` matches the configuration you selected.

-   If monitoring is enabled, inspect its resource and pods:

    ```bash
    oc get monitoring default-monitoring
    oc get pods -n redhat-ods-monitoring
    ```

    Confirm that the services required by your configuration are available. Expected pod names for an all built-in deployment:

    -   `alertmanager-data-science-monitoringstack-#`
    -   `data-science-collector-collector-#`
    -   `prometheus-data-science-monitoringstack-#`
    -   `tempo-data-science-tempomonolithic-#`
    -   `thanos-querier-data-science-thanos-querier-#`

    A metrics-only configuration does not require a Tempo deployment. If you set `loki: true`, expect the Loki pods in the monitoring namespace as well.

-   For built-in metrics, open **Observe &amp; monitor** &gt; **Dashboard** in Red Hat OpenShift AI and verify that the expected platform dashboards load.

    Dashboard availability and telemetry availability are separate checks. Panels can have no data until the relevant workloads produce metrics and collection is active.

-   For external export, verify that telemetry from a configured source reaches the selected external destination. Built-in observability dashboards are not provided by the external-only configuration.

-   If you selected no platform observability, confirm that the monitoring management state is `Removed`.
