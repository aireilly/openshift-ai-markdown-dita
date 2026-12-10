---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Archived trace search and retrieval behavior {#mlflow-archived-traces-search-and-retrieval}

After traces are archived, their span payloads are stored in S3-compatible artifact storage instead of the SQL tracking database. Trace metadata, tags, and column-based span attributes remain in the database. This tiered storage model affects which search filters work and how traces are retrieved.

## Search filter behavior {#_search_filter_behavior .section}

**Search filters for archived traces**

<table>
<thead>
<tr><th>Filter type</th><th>Works after archival</th><th>Details</th></tr>
</thead>
<tbody>
<tr><td><p>Metadata-based filters: timestamp, state, tags, trace attributes</p></td><td><p>Yes</p></td><td><p>Trace metadata remains in the tracking database after archival.</p></td></tr>
<tr><td><p>Column-based span filters: <code>span.name</code>, <code>span.type</code>, <code>span.status</code></p></td><td><p>Yes</p></td><td><p>These span attributes are stored as dedicated database columns and are retained after archival.</p></td></tr>
<tr><td><p>JSON-based span filters: <code>span.attributes.*</code>, <code>span.content</code></p></td><td><p>No</p></td><td><p>These filters depend on the <code>spans.content</code> column, which is cleared when the span payload moves to artifact storage.</p></td></tr>
<tr><td><p><code>trace.text</code></p></td><td><p>No</p></td><td><p>This filter searches span payloads, which are no longer in the tracking database after archival.</p></td></tr>
</tbody>
</table>

## Trace retrieval {#_trace_retrieval .section}

Archived traces remain accessible through the OpenShift AI dashboard and the MLflow API. When you open an archived trace, MLflow reads the span payloads from artifact storage transparently. The dashboard displays a loading state while the span payload is retrieved from artifact storage. The retrieval process is the same as for active traces, but latency increases because span data is read from object storage instead of the database.

The trace detail endpoint returns the complete payload regardless of whether a trace is active or archived. For details about the trace search and retrieval API endpoints, see the [MLflow REST API reference](https://mlflow.org/docs/latest/api_reference/rest-api.html).

You cannot append new spans to an archived trace. If an application attempts to write spans to an archived trace, MLflow returns a write-conflict error.

## Additional resources

-   [Archive MLflow traces](mlflow-trace-archival-overview.md)
-   [Configure trace archival](configuring-mlflow-trace-archival.md)
-   [MLflow REST API reference](https://mlflow.org/docs/latest/api_reference/rest-api.html)
-   [MLflow trace archival documentation](https://mlflow.org/docs/latest/genai/tracing/observe-with-traces/archive-traces/)
