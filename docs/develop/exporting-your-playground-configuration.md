---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Export your playground configuration {#exporting-your-playground-configuration}

Export your gen AI playground configuration as a Python code template so that you can use it in your local development environment, such as a notebook or IDE.

## Prerequisites

-   You have configured your playground instance with the settings that you want to capture in your code template. This includes:
    -   Selecting a model.
    -   Setting model parameters, such as model temperature, to your required values.
    -   Optional: Uploading files or selecting a vector store in the **Knowledge** tab.
    -   Optional: Authorizing and enabling servers in the **MCP** tab.
    -   Optional: Uploading an image in the chat to include vision code in the template.
    -   Optional: Selecting an ASR model in the **Model** tab to include audio transcription code in the template.

## About this task

!!! important
    This code is a template and is not a runnable script. It provides a starting point that shows your configuration, including the model, MCP tools, and RAG files used.

## Procedure

1.  In the playground, configure your required settings.

2.  Click the **View code** button.

    A dialog opens, displaying a Python code template.

3.  Click **Copy code**.

4.  Paste the code into your local development environment.


## Verification

-   Review the pasted code in your local environment.
-   Confirm that the template includes the correct model, MCP tools, and RAG files from your playground configuration. If you uploaded an image, confirm the template includes vision image upload code. If you selected an ASR model, confirm the template includes audio transcription code.

!!! note
    When vision or audio transcription features are configured in your playground session, the exported Python template includes additional code sections:

    -   If an image has been uploaded, the template includes code to upload the image and pass it as visual input to the model.
    -   If an ASR model is selected, the template includes code to transcribe an audio file by using the ASR model’s endpoint and feed the transcription into the conversation.
