---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Index documents for an AutoRAG pattern {#index-documents-for-autorag}

Start an indexing pipeline from a selected AutoRAG pattern to process its configured documents and populate the vector store for subsequent queries.

## Prerequisites

-   You have selected a pattern from a completed AutoRAG run.
-   The pattern offers the **Run indexing pipeline** action.
-   The run’s object storage, MaaS embedding model, and vector-database connections remain available.

## About this task

Optimization uses a document sample of up to 1 GiB. The indexing pipeline processes the configured source locations without that sampling, so index the documents before using the pattern to query the full collection.

## Procedure

1.  Open the completed run from **Gen AI studio** → **AutoRAG**.

2.  In the selected pattern’s actions menu, click **Run indexing pipeline**.

3.  In **Start indexing pipeline run**, review or change the **Run name** and optionally enter a description.

4.  Expand **Show run parameters** and review the source locations and pattern settings.

    The parameters are read-only in this dialog and come from the selected pattern.

5.  Click **Run**.

6.  Open the AI Pipelines **Runs** page for the project and monitor the indexing run.

7.  After the run completes, open its `indexing_report_html` or `indexing_report` output on the project’s **Artifacts** page. Use the artifact’s original run to identify the correct report. See [View pipeline artifacts](https://docs.redhat.com/en/documentation/red_hat_openshift_ai_self-managed/3.6/html/working_with_ai_pipelines/managing-pipeline-experiments_ai-pipelines#viewing-pipeline-artifacts_ai-pipelines).

8.  Compare the report’s completed and failed document counts with the total document count.

    A pipeline can report individual document failures while continuing to process other documents. Resolve failures that affect the content your application needs before relying on the index.


## Verification

-   The indexing run completes successfully.
-   The indexing report accounts for the expected documents, and you have resolved failures affecting the content your application needs.

## Next steps

-   [Ask questions with an AutoRAG inference notebook](running-rag-pattern.md)

## Additional resources

-   [Manage pipeline runs](https://docs.redhat.com/en/documentation/red_hat_openshift_ai_self-managed/3.6/html/working_with_ai_pipelines/managing-pipeline-runs_ai-pipelines)
