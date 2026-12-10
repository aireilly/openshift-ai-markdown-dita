---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Add RAG to your code {#t-hhd-adding-rag-to-your-code}

A prepared notebook lets you start immediately, without extracting or copying code from the Playground.

## Prerequisites

-   You have set up a workbench according to [Create a workbench](t-hhd-creating-a-workbench.md).
-   You have ingested RAG data through either [Ingest documents with a pipeline](t-hhd-ingesting-documents-with-a-pipeline.md) or [Try RAG in the playground](t-hhd-trying-rag-in-the-playground.md).

## Procedure

1.  Navigate to your workbench. If you don't have it open, find it through the OpenShift AI dashboard &gt; Projects &gt; your project.

2.  In the workbench, open the notebook [`2_rag.ipynb`](https://github.com/rh-aiservices-bu/hospital-helpdesk/blob/main/2_rag.ipynb) and complete it. Then, continue this tutorial.


## Verification

1.  At the end of the notebook, you see answers similar to this:

    ![Code RAG Answers](../images/t-hhd-code-rag-answers.png)

2.  You now also have MLflow traces to inspect. In the OpenShift AI dashboard, select **Observe &amp; Monitor** &gt; **Agent observability**, and then open the latest trace. The model makes tool calls to retrieve the documents you uploaded earlier.

    ![MLflow RAG Trace](../images/t-hhd-mlflow-rag-trace.png)

3.  You can also use the timeline view to see how long each retrieval step took.

    ![RAG Trace Span](../images/t-hhd-rag-trace-span.png)

    !!! note
        This is agentic RAG, not traditional RAG: the model calls a tool to fetch the document chunks it needs for context. Here, it calls the tool three times, likely because it is a small model.


## Next steps

Now that you have built a RAG application, look at tools and agentic workflows in [Tools and agents](t-hhd-tools-and-agents.md)
