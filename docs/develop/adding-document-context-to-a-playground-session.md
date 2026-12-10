---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Add document context to a playground session {#adding-document-context-to-a-playground-session}

You can upload documents to provide retrieval augmented generation \(RAG\) context to the model during your playground session. Uploaded documents are processed through the RAG pipeline, which creates an inline vector store with embeddings derived from the file content. Unlike image upload, documents are not sent as visual input to the model.

## Prerequisites

-   You have configured a playground for your project.
-   A model is deployed and available as an AI asset endpoint in your project.

## About this task

!!! important
    Multimodal input support in the Gen AI Studio Playground is a Technology Preview feature only. Technology Preview features are not supported with Red Hat production service level agreements \(SLAs\) and might not be functionally complete. Red Hat does not recommend using them in production. These features provide early access to upcoming product features, enabling customers to test functionality and provide feedback during the development process.

    For more information about the support scope of Red Hat Technology Preview features, see [Technology Preview Features Support Scope](https://access.redhat.com/support/offerings/techpreview/).

## Procedure

1.  From the OpenShift AI dashboard, click **Gen AI studio** → **Playground**.

2.  From the **Model** list, select the model that you want to test.

3.  Click **Attach** in the message input area.

4.  From the attach menu, select **Upload documents**.

5.  Select one or more files.

    The supported file formats are PDF, CSV, and TXT. You can upload up to 10 files, with a maximum size of 10 MB per file.

6.  Enter a text prompt in the message input field.

    If you do not enter text, the system generates a default prompt.

7.  Click **Send**.


## Verification

-   The model response references content from the uploaded documents, indicating that the RAG pipeline retrieved relevant context.

## Additional resources

-   [How multimodal input extends model evaluation](how-multimodal-input-extends-model-evaluation.md)
-   [Test your model with retrieval augmented generation](testing-your-model-with-rag.md)
