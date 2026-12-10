---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Configure trace archival {#configuring-mlflow-trace-archival}

You can enable trace archival by adding the `traceArchival` section to the `MLflow` custom resource \(CR\). The MLflow Operator then creates a Kubernetes `CronJob` that periodically moves older trace span payloads from the SQL tracking store to S3-compatible artifact storage.

## Prerequisites

-   You have cluster administrator privileges for your OpenShift cluster.
-   You have installed and configured MLflow on Red Hat OpenShift AI.
-   The MLflow deployment can write to the URI that you plan to set in `spec.traceArchival.location`. For S3-compatible URIs, the archival `CronJob` inherits the credential environment from the `MLflow` CR `spec.env` and `spec.envFrom` fields. For `file://` URIs, `spec.storage` must use shared `ReadWriteMany (RWX)` storage.

## Procedure

1.  Update the `MLflow` CR to enable trace archival:

    **Example `MLflow` CR with trace archival enabled**

    ```yaml
    apiVersion: mlflow.opendatahub.io/v1
    kind: MLflow
    metadata:
      name: mlflow
    spec:
      backendStoreUriFrom:
        name: mlflow-db-credentials
        key: backend-store-uri
      serveArtifacts: true
      artifactsDestination: "s3://mlflow-artifacts"
      traceArchival:
        enabled: true
        schedule: "<cron_schedule>"
        location: "<archive_storage_uri>"
        retention: "<retention_period>"
        maxTracesPerPass: <max_traces>
    ```

    where:

    `enabled: true`
    :   Enables trace archival. The default value is `false`. When set to `true`, the MLflow Operator creates a `CronJob` that runs the archival process on the configured schedule.

    `<cron_schedule>`
    :   Specifies the cron expression that controls how often the archival `CronJob` runs. The default value is `0 */6 * * *`, which runs every 6 hours.

    `<archive_storage_uri>`
    :   Specifies the S3-compatible URI where archived trace span payloads are stored, for example `s3://mlflow-trace-archive`. A `file://` archive location is supported only when `spec.storage` uses shared `ReadWriteMany (RWX)` storage. Persistent volume claims that do not provide RWX storage are not supported. This field is required when trace archival is enabled.

    `<retention_period>`
    :   Specifies the age threshold after which traces are eligible for archival. The value must use the format `<number><unit>`, where the unit is `m` for minutes, `h` for hours, or `d` for days. For example, `30d` archives traces older than 30 days. This field is required when trace archival is enabled.

    `<max_traces>`
    :   Specifies the maximum number of traces to archive in a single `CronJob` run. The default value is `1000`. The minimum value is `1`.

2.  Apply the updated `MLflow` CR:

    ```terminal
    $ oc apply -f mlflow.yaml
    ```

3.  Optional: To allow specific experiments to use a longer retention period than the server default, add experiment IDs to the `longRetentionAllowlist` field:

    ```yaml
    spec:
      traceArchival:
        enabled: true
        schedule: "0 */6 * * *"
        location: "s3://mlflow-trace-archive"
        retention: "30d"
        longRetentionAllowlist:
          - "<experiment_id_1>"
          - "<experiment_id_2>"
    ```

    where:

    `<experiment_id_1>`, `<experiment_id_2>`
    :   Specifies the IDs of experiments that are permitted to set a retention period longer than the server default. You can list up to 64 experiment IDs.

4.  Optional: To configure compute resources for the archival `CronJob`, add the `resources` field:

    ```yaml
    spec:
      traceArchival:
        resources:
          requests:
            cpu: "500m"
            memory: "512Mi"
          limits:
            cpu: "1"
            memory: "1Gi"
    ```


## Verification

-   Confirm that the archival `CronJob` was created:

    ```terminal
    $ oc get cronjob -n <mlflow_namespace>
    ```

    The output lists a `CronJob` with the schedule that you configured.

-   Verify that the `MLflow` CR shows the expected trace archival configuration:

    ```terminal
    $ oc describe mlflow mlflow -n <mlflow_namespace>
    ```

    If `oc apply` completes without error but no `CronJob` is displayed, confirm that the `traceArchival` field was accepted by running:

    ```terminal
    $ oc get mlflow mlflow -n <mlflow_namespace> -o jsonpath='{.spec.traceArchival}'
    ```

    If this returns empty, the MLflow Operator version does not support trace archival.


## Additional resources

-   [Archive MLflow traces](mlflow-trace-archival-overview.md)
-   [MLflow and MLflowConfig configuration parameters](configuring-mlflow-custom-resources.md)
-   [Configure trace archival retention for experiments](configuring-mlflow-trace-archival-retention.md)
