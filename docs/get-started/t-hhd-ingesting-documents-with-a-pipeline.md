---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Ingest documents with a pipeline {#t-hhd-ingesting-documents-with-a-pipeline}

Now that you have used RAG from the Playground, you can do the same thing in code.

## Prerequisites

-   You have set up a workbench according to [Create a workbench](t-hhd-creating-a-workbench.md).
-   You have set up the playground as described in [Chat with your model in the playground](t-hhd-chatting-in-the-playground.md).

## About this task

RAG has two parts:

-   Ingestion: loads your documents into the RAG database.
-   Querying: uses those documents to answer questions with the model.

Start with ingesting documents. You build the ingestion pipeline so you can run it again whenever you add new documents.

## Procedure

1.  Navigate to your workbench. If you don't have it open, find it through the OpenShift AI dashboard &gt; Projects &gt; your project.

2.  In the workbench, open and review the file called `rag_pipeline.py`. This is a pipeline built with the Kubeflow Pipelines Python SDK.

    This pipeline contains the steps needed to chunk and ingest a new document into your RAG database: [it\_facilities\_guide.pdf](https://github.com/rh-aiservices-bu/hospital-helpdesk/blob/main/it_facilities_guide.pdf)

    This document was uploaded previously into the S3 bucket you connected to in [Connect to your data](t-hhd-connecting-to-your-data.md).

3.  To compile and run the pipeline, click the play button in the top menu.

    ![Run Pipeline](../images/t-hhd-run-pipeline.png)


## Verification

1.  The following output appears:

    ![Console Output](../images/t-hhd-console-output.png)

2.  You can now view the pipeline run in the OpenShift AI dashboard. Select **Develop &amp; train** &gt; **Pipelines** &gt; **Runs** from the left menu, then click the run that appears.

    ![Pipeline Run](../images/t-hhd-pipeline-run.png)

3.  Track the pipeline progress here. After a few minutes, both steps turn green. You can also click each step to see more details.

    ![Running Pipeline](../images/t-hhd-running-pipeline.png)

4.  If you completed [Try RAG in the playground](t-hhd-trying-rag-in-the-playground.md) and did not specify a custom `VECTOR_STORE_NAME` in the pipeline, the new file will appear in the Playground automatically.

    Try enabling RAG and asking: `I forgot my password and am locked out of my account. How do I reset it?`

    ![File in Playground](../images/t-hhd-file-in-playground.png)


## Next steps

Now that you have the data ingested, create RAG programmatically with tracing in [Add RAG to your code](t-hhd-adding-rag-to-your-code.md).
