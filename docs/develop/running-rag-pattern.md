---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Ask questions with an AutoRAG inference notebook {#running-rag-pattern}

Run the inference notebook generated for an AutoRAG pattern in a workbench to ask questions against your indexed documents and inspect the responses.

## Prerequisites

-   You have selected a pattern from a completed AutoRAG run.
-   You have a running workbench with access to the pattern’s MaaS models and vector database.
-   You have the MaaS and database connection details used by the pattern.
-   The pattern’s documents have been indexed, or you can run its indexing notebook before inference.

## Procedure

1.  Open the AutoRAG run and, in the selected pattern’s actions menu, select **Save as inference notebook**.

2.  If you need to index documents from the workbench, also select **Save as indexing notebook** for the same pattern. Alternatively, use [Index documents for an AutoRAG pattern](index-documents-for-autorag.md).

3.  Upload the notebooks to the workbench and open them.

4.  Configure the connections listed in the notebooks:

    -   MaaS: `MAAS_BASE_URL` and `MAAS_API_KEY`.
    -   Vector database: the provider-specific environment variables listed in the generated notebook.
    -   S3-compatible object storage: the connection for source documents and evaluation data when running indexing or loading evaluation questions.

        Use the same vector store and collection for indexing and inference. Keep credentials in workbench connections or environment variables rather than saving them in notebook source.

5.  Install the dependencies specified in the notebooks' setup instructions.

    For a disconnected environment, arrange access to the listed packages and extraction models before running the setup cells.

6.  If indexing is required, run the indexing notebook’s setup, document extraction, and vector-store population cells. Inspect its output before continuing.

7.  Open the inference notebook and run the setup, MaaS client, and RAG component initialization cells in order.

8.  Run the query cell and enter a representative question.

9.  Review the generated response and repeat with questions that exercise important parts of your document collection.


## Verification

-   The required notebook cells complete without errors.
-   The inference notebook returns answers supported by the indexed documents.

## Troubleshooting {.section .tasktroubleshooting}

-   For authentication or connectivity errors, verify the MaaS and vector-database connection details and the models used by the pattern.
-   If retrieval returns no relevant documents, verify that indexing completed and that inference uses the same database and collection.

## Additional resources

-   [Evaluate AutoRAG results](evaluating-autorag-results.md)
-   [Download an AutoRAG starter kit](download-autorag-starter-kit.md)
