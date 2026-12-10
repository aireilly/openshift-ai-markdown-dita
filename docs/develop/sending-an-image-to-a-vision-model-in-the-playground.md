---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Send an image to a vision model in the playground {#sending-an-image-to-a-vision-model-in-the-playground}

You can upload an image with a text prompt to test how a vision-enabled model interprets visual input. The model generates a text response based on the image content and your prompt.

## Prerequisites

-   You have configured a playground for your project.
-   A vision-enabled model is deployed and available as an AI asset endpoint in your project. The model’s `InferenceService` or `LLMInferenceService` resource must have the `opendatahub.io/model-capabilities` annotation set to include `"vision"`. For more information, see [Model and runtime requirements for the playground](model-and-runtime-requirements-for-the-playground.md).
-   The vision-enabled model is selected in the playground **Model** dropdown.

## About this task

!!! important
    Multimodal input support in the Gen AI Studio Playground is a Technology Preview feature only. Technology Preview features are not supported with Red Hat production service level agreements \(SLAs\) and might not be functionally complete. Red Hat does not recommend using them in production. These features provide early access to upcoming product features, enabling customers to test functionality and provide feedback during the development process.

    For more information about the support scope of Red Hat Technology Preview features, see [Technology Preview Features Support Scope](https://access.redhat.com/support/offerings/techpreview/).

## Procedure

1.  From the OpenShift AI dashboard, click **Gen AI studio** → **Playground**.

2.  From the **Model** list, select a vision-enabled model.

3.  Click **Attach** in the message input area.

4.  From the attach menu, select **Upload image**.

5.  Select a JPG or PNG file up to 10 MB.

6.  Wait for the file to upload.

7.  Enter a text prompt in the message input field.

    If you do not enter text, the system uses the default prompt "Describe the image."

8.  Click **Send**.

9.  Review the inline image and the model response in the chat transcript.

10. To upload a different image, click **New Chat** to start a new conversation.


## Verification

-   The image is displayed inline in the chat transcript and the model returns a text response that references the image content.

## Additional resources

-   [How multimodal input extends model evaluation](how-multimodal-input-extends-model-evaluation.md)
-   [Model and runtime requirements for the playground](model-and-runtime-requirements-for-the-playground.md)
