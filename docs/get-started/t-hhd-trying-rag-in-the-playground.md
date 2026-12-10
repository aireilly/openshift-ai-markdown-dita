---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Try RAG in the playground {#t-hhd-trying-rag-in-the-playground}

RAG \(Retrieval Augmented Generation\) is a technique where you feed information relevant to the current conversation into the prompt, so that the LLM has more context when it generates an answer.

## Prerequisites

-   You have created the playground as described in [Chat with your model in the playground](t-hhd-chatting-in-the-playground.md).

## About this task

The playground you have been using is built on top of something called OGX \(Open GenAI Stack\) which you can also use for RAG, specifically splitting large documents into smaller chunks, ingesting them into a vector database, and retrieving them.

You can use the LLM to answer specific questions, such as:

`An infusion pump is showing error code 525. Who do I contact for a replacement and where do I send the faulty unit?`

Before you build your own RAG behavior, you can try out RAG with your model inside the Playground. You can upload documents and see the replies you get with your system prompt.

## Procedure

1.  Download the following file, which contains information about your hospital's standard operating procedures: [oak\_hospital\_regulations.pdf](https://github.com/rh-aiservices-bu/hospital-helpdesk/blob/main/oak_hospital_regulations.pdf)

2.  Navigate to the Playground by selecting **Gen AI studio** &gt; **Playground**, and ensure that you select your project.

3.  If the **Settings** panel is not open, click **Settings**. Click the **RAG** tab, and then turn on the **RAG** toggle.

    ![Enable RAG](../images/t-hhd-enable-rag.png)

4.  Click **Upload** under **Add files** and select the `oak_hospital_regulations.pdf` file you just downloaded.

5.  Change the chunk length to 200 and the overlap to 100 to get smaller chunks, and then click **Upload**.

    ![Upload Settings](../images/t-hhd-upload-settings.png)

6.  The upload might take a few minutes while the file is processed. The result appears as follows:

    ![PDF Uploaded](../images/t-hhd-pdf-uploaded.png)


## Verification

1.  Verify that your system prompt is loaded.
2.  To get a baseline response, turn off RAG and see how the model behaves without it. Ask this question:

    ```text
    An infusion pump is showing error code 525.
    Who do I contact for a replacement and where do I send the faulty unit?
    ```

3.  Create a new chat by clicking **New chat**. Turn on RAG, and then ask the same question.
4.  With RAG turned on, you see an answer similar to this:

    ![Playground RAG response](../images/t-hhd-playground-rag-response.png)

5.  You can ask more questions, such as `Where is the Biomedical Engineering department located?`

!!! note
    Small models, such as `Qwen2.5-1.5B-Instruct-quantized.w8a8`, might not base their answers on the documents that you provide for RAG. This is a limitation of small models with this RAG approach.

The Playground is not connected to MLflow, so you do not see traces here. You view traces later, when you run RAG in code.

## Next steps

Now that you have tested RAG, implement it programmatically, starting with [Ingest documents with a pipeline](t-hhd-ingesting-documents-with-a-pipeline.md).
