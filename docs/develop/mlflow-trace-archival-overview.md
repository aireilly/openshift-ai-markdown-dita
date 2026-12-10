---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Archive MLflow traces {#mlflow-trace-archival-overview}

Trace archival moves older trace span payloads from the SQL tracking store to S3-compatible artifact storage. This reduces database size while preserving trace access for debugging, auditing, and evaluation. A `file://` archive location also works with `ReadWriteMany` storage.

Trace archival is built on three architectural layers:

Archival Engine
:   A background process that migrates trace span payloads from PostgreSQL to S3-compatible artifact storage. On Red Hat OpenShift AI, this runs as a Kubernetes `CronJob`.

Metadata Preservation
:   Trace metadata, including timestamps, trace IDs, tags, status, and column-based span attributes, remains in the PostgreSQL tracking database after archival.

Transparent Retrieval
:   Archived traces are fetched from S3 on-demand and displayed identically to active traces. No special tools or API changes are required to view archived trace data.

MLflow tracks the location of span payloads through trace tags:

`mlflow.trace.spansLocation`
:   Indicates where span payloads are stored. When unset or set to `TRACKING_STORE`, span payloads are in the SQL tracking database. When set to `ARCHIVE_REPO`, span payloads are archived to object storage.

`mlflow.trace.archiveLocation`
:   After archival, this tag contains the artifact URI where the span payloads are stored.

`mlflow.trace.archivalFailure`
:   Set on traces with malformed data that the archival engine cannot process. The engine skips traces with this tag on subsequent passes.

Archived span payloads are stored as OpenTelemetry Protocol \(OTLP\) `TracesData` protobuf files in object storage at `{archive_location}/{experiment_id}/traces/{trace_id}/artifacts/traces.pb`.

During archival, the engine uploads span payloads to object storage, then finalizes the operation by clearing the SQL span content and updating the trace tags. If the upload fails, the trace remains database-backed and retries on the next scheduler pass. Metadata-based and tag-based search filters continue to work after archival, but filters that depend on span payloads, such as `trace.text` and `span.content`, no longer match archived traces.

On Red Hat OpenShift AI, trace archival runs as a Kubernetes `CronJob` managed by the MLflow Operator. The `CronJob` runs as a single instance with `concurrencyPolicy: Forbid`, which prevents overlapping archival runs. The MLflow server receives the archival configuration so that the dashboard can display the archival state of traces.

!!! note
    The archival engine runs as a single replica per namespace.

Retention policies control how long traces remain in the tracking database before the archival `CronJob` moves them to artifact storage. You can configure retention at two levels:

Server
:   Set through the `spec.traceArchival.retention` field in the `MLflow` custom resource \(CR\). This value applies to all experiments unless overridden.

Experiment
:   Set through the MLflow CLI, Python API, or the OpenShift AI dashboard. An experiment retention that is shorter than the server policy takes effect automatically. An experiment retention that is longer than the server policy takes effect only if the experiment ID is listed in the `longRetentionAllowlist` field of the `MLflow` CR.

!!! important
    Trace archival is disabled by default and must be explicitly enabled through the `MLflow` CR. When enabled, archival moves span payloads to artifact storage but never deletes trace metadata from the database. Payloads are moved, not copied then deleted: the S3 upload is confirmed before the database record is updated. However, archival cannot be undone. After a trace is archived, its span payloads are served from artifact storage and cannot be moved back to the tracking database. You can still view and retrieve archived traces through the dashboard and the MLflow API, but retrieval latency increases because span data is read from object storage.

The following limitations apply to trace archival:

-   Trace archival applies only to trace span payloads. Experiment runs, model versions, registered models, and other MLflow data types are not archived.
-   To permanently remove archived traces, use the `delete_traces` API. This removes the tracking database rows and deletes the archived `traces.pb` span payloads from object storage.
-   Archival runs on a scheduled batch basis through the `CronJob`. Real-time or streaming archival is not supported.
-   Archived traces cannot be restored to the active tracking database. Once a trace is archived, its span payloads remain in artifact storage permanently.
-   A `file://` archive location is supported only when `spec.storage` uses shared `ReadWriteMany (RWX)` storage. Persistent volume claims that do not provide RWX storage are not supported.

## Additional resources

-   [Configure trace archival](configuring-mlflow-trace-archival.md)
-   [Configure trace archival retention for experiments](configuring-mlflow-trace-archival-retention.md)
-   [Archived trace search and retrieval behavior](mlflow-archived-traces-search-and-retrieval.md)
-   [MLflow trace archival documentation](https://mlflow.org/docs/latest/genai/tracing/observe-with-traces/archive-traces/)
