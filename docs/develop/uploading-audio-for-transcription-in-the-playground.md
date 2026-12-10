---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Upload audio for transcription in the playground {#uploading-audio-for-transcription-in-the-playground}

You can upload an audio file in the playground to convert speech to text using an Automatic Speech Recognition \(ASR\) model. The transcribed text is automatically included in your message when you click **Send**.

## Prerequisites

-   You have configured a playground for your project.
-   A model is deployed and available as an AI asset endpoint in your project.
-   At least one model in your workspace has the `audio-transcription` capability. For more information, see [Model and runtime requirements for the playground](model-and-runtime-requirements-for-the-playground.md).

## About this task

!!! important
    Multimodal input support in the Gen AI Studio Playground is a Technology Preview feature only. Technology Preview features are not supported with Red Hat production service level agreements \(SLAs\) and might not be functionally complete. Red Hat does not recommend using them in production. These features provide early access to upcoming product features, enabling customers to test functionality and provide feedback during the development process.

    For more information about the support scope of Red Hat Technology Preview features, see [Technology Preview Features Support Scope](https://access.redhat.com/support/offerings/techpreview/).

## Procedure

1.  From the OpenShift AI dashboard, click **Gen AI studio** → **Playground**.

2.  In the settings panel, click the **Model** tab.

3.  Click **Add audio transcription model**.

4.  From the dropdown, select a transcription model. Models with the `audio-transcription` capability are listed.

5.  In the message bar, click **Attach**.

6.  From the attach menu, click **Upload audio**.

7.  Select a WAV or MP3 audio file. The maximum file size is 10 MB.

8.  Wait for the transcription to complete. The transcribed text is included automatically when you send the message.

9.  Optional: Type additional text in the message input alongside the transcription.

10. Click **Send**.

11. To discard the transcription without sending, remove the audio file before sending.


## Verification

-   After sending, the model responds to the transcribed content in the chat transcript.

One audio file per message is supported. To transcribe another audio file, send the current message first or discard the current transcription. You can transcribe audio in multiple messages across the same conversation, and audio and images can coexist in the same conversation across different messages.

Audio transcription requires a namespace-deployed or custom-endpoint ASR model. MaaS models are not supported as ASR endpoints.

## Additional resources

-   [How multimodal input extends model evaluation](how-multimodal-input-extends-model-evaluation.md)
-   [Model and runtime requirements for the playground](model-and-runtime-requirements-for-the-playground.md)
