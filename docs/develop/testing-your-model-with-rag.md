---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Test your model with retrieval augmented generation \(RAG\) {#testing-your-model-with-rag}

You can enhance your model responses by providing contextual information from your own documents using retrieval augmented generation \(RAG\). When you create a playground, OpenShift AI automatically provisions a pgvector-enabled PostgreSQL instance to store document embeddings for RAG. No database setup is required, and your embeddings persist across pod restarts on a persistent volume.

## Prerequisites

-   You have configured a playground for your project.
-   You have the document files ready to upload. The supported file formats are PDF, DOC, or CSV. You can upload up to 10 files, with a maximum size of 10MB per file.

## About this task

!!! important
    The default auto-provisioned pgvector vector store for Gen AI Studio playground RAG is a Technology Preview feature only. Technology Preview features are not supported with Red Hat production service level agreements \(SLAs\) and might not be functionally complete. Red Hat does not recommend using them in production. These features provide early access to upcoming product features, enabling customers to test functionality and provide feedback during the development process.

    For more information about the support scope of Red Hat Technology Preview features, see [Technology Preview Features Support Scope](https://access.redhat.com/support/offerings/techpreview/).

!!! note
    If you upgraded from a previous version of OpenShift AI, playgrounds that used the inline Milvus vector store enter a failed state after the upgrade. Delete the failed playground and create a new one by clicking **Gen AI studio** → **Playground**, then re-upload your documents. Vectors stored in inline Milvus are not migrated to the pgvector backend.

## Procedure

1.  From the OpenShift AI dashboard, click **Gen AI studio** → **Playground**.

2.  In the settings panel, click the **Knowledge** tab.

3.  Click **Upload files**.

4.  Click **Upload**.

    The **Upload files** dialog opens.

5.  Drag and drop your file or click to browse and select a file from your local system.

6.  Optional: Adjust the **Maximum chunk length** and **Chunk overlap** and **Delimiter** values as needed for your document type. For more information about these settings, see [Understanding RAG settings](understanding-rag-settings.md).

7.  Click **Upload**.

    Wait for the file to finish processing. A **Source uploaded** notification appears, and the file is listed under **Uploaded files**.

8.  Repeat these steps to upload additional files if needed.

9.  Optional: In the **Prompt** tab, review or edit the system instructions. The playground provides a default prompt.

10. In the chat input field, ask a question related to your documents that the model would not know otherwise.

11. Observe the model response.

    !!! tip
        If the model does not use its knowledge search tool, you can modify the system instructions in the **Prompt** tab to change this behavior.

        To ensure that the model actively utilizes the available RAG documents rather than relying solely on its pre-trained data, refine the system prompt by including directives as shown in the following examples:

        -   **To force use:** "You **MUST** use the `knowledge_search` tool to obtain updated information."
        -   **To specify context:** "Always search the knowledge base before answering questions about company policies, recent events, or specific documentation."

    !!! note
        After you send a prompt, the **Send** button changes to a **Stop** button. Click it to interrupt the model response.

12. Optional: To clear the chat history and start a new conversation, click **New Chat**. Your playground configuration settings are preserved.


## Verification

-   The model retrieves information from the uploaded documents to answer the questions.

## Additional resources

-   [Choosing a knowledge source for playground RAG](choosing-a-knowledge-source-for-playground-rag.md)
-   [Use an external vector store for RAG in the playground](using-an-external-vector-store-for-rag-in-the-playground.md)
