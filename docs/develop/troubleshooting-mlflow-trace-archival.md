---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Trace archival troubleshooting {#troubleshooting-mlflow-trace-archival}

Diagnose and resolve common trace archival problems.

Traces are not archiving on schedule
:   **Problem**

    The archival `CronJob` does not exist or the `MLflow` custom resource \(CR\) is misconfigured.

    **Resolution**

    Verify that the archival `CronJob` exists by running `oc get cronjob -n <mlflow_namespace>`. Confirm that the `MLflow` CR has `traceArchival.enabled` set to `true` and that you have configured the `schedule`, `location`, and `retention` fields.

A trace has the `mlflow.trace.archivalFailure` tag
:   **Problem**

    The trace has malformed data that prevents archival. The archival scheduler skips traces with this tag on later passes.

    **Resolution**

    Fix the underlying trace data, then clear the failure tag by using the `mlflow.client.MlflowClient.delete_trace_tag()` method. The archival scheduler retries the trace on the next pass after you remove the tag.

Search results do not include expected traces
:   **Problem**

    You are using `trace.text`, `span.content`, or `span.attributes.*` filters, which do not match archived traces because these filters depend on span payloads that have been moved to artifact storage.

    **Resolution**

    Use metadata-based or tag-based filters instead. For more information about which filters work after archival, see [Archived trace search and retrieval behavior](mlflow-archived-traces-search-and-retrieval.md).

An `archive-now` request has no visible effect
:   **Problem**

    The `--trace-archive-now` flag marks the experiment for archival on the next scheduler pass. It does not run archival immediately from the client.

    **Resolution**

    Wait for the next scheduled `CronJob` run. If the request is still pending after the next run, check for traces eligible for retry or malformed traces that the scheduler cannot process. The request clears after the scheduler archives all matching traces or only terminal failures remain.

The archival `CronJob` completes but no traces move to archived status
:   **Problem**

    The retention period has not elapsed for any traces, or the S3 storage connection is failing silently.

    **Resolution**

    Verify that traces older than the configured retention period exist in the tracking database. Check the `CronJob` pod logs for S3 connection errors by running `oc logs job/<cronjob_pod_name> -n <mlflow_namespace>`.

## Additional resources

-   [Configure trace archival](configuring-mlflow-trace-archival.md)
-   [Archive MLflow traces](mlflow-trace-archival-overview.md)
