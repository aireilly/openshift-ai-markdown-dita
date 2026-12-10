---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Use an external vector store for RAG in the playground {#using-an-external-vector-store-for-rag-in-the-playground}

If your administrator has configured external vector stores for your project, you can select one in the Gen AI Studio playground to use as a knowledge source for RAG. This approach is for users who need persistent, shared, or production-grade vector storage instead of the auto-provisioned default. If you do not need an external vector store, you can upload files directly through the **Knowledge** tab instead. For more information, see [Test your model with retrieval augmented generation \(RAG\)](testing-your-model-with-rag.md).

## Prerequisites

-   You have configured a playground for your project.
-   An administrator has configured external vector stores for the playground. For more information, see [Configure external vector stores for the playground](configuring-external-vector-stores-for-the-playground.md).

## About this task

!!! important
    External vector stores for RAG in the Gen AI Studio playground is a Technology Preview feature only. Technology Preview features are not supported with Red Hat production service level agreements \(SLAs\) and might not be functionally complete. Red Hat does not recommend using them in production. These features provide early access to upcoming product features, enabling customers to test functionality and provide feedback during the development process.

    For more information about the support scope of Red Hat Technology Preview features, see [Technology Preview Features Support Scope](https://access.redhat.com/support/offerings/techpreview/).

## Procedure

1.  From the OpenShift AI dashboard, click **Gen AI studio** → **Playground**.

2.  In the settings panel, click the **Knowledge** tab.

    !!! note
        The tab is labeled **Knowledge** when external vector store support is enabled. If you see a tab labeled **RAG** instead, external vector stores are not enabled for your environment.

3.  At the top of the **Knowledge** tab, enable the **RAG** toggle.

4.  Select **Use an existing vector store**.

    A list of available external vector stores appears.

5.  Select the vector store that you want to use.

6.  In the chat input field, ask a question about specific content stored in the selected vector store.


## Verification

-   The model response includes information from the external vector store that is not part of the model’s general training data. If the response contains details specific to your stored documents, the vector store connection is working correctly.

## Additional resources

-   [Choosing a knowledge source for playground RAG](choosing-a-knowledge-source-for-playground-rag.md)
-   [Test your model with retrieval augmented generation \(RAG\)](testing-your-model-with-rag.md)
