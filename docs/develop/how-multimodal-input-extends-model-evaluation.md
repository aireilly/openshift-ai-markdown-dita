---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# How multimodal input extends model evaluation {#how-multimodal-input-extends-model-evaluation}

You can send non-text inputs with text prompts to models that support them in the gen AI playground. You can upload images for vision inference, upload audio files for speech-to-text transcription, and attach documents for retrieval augmented generation \(RAG\) context. This multimodal input helps you evaluate model behavior across input types without writing API calls or using external tools.

!!! important
    Multimodal input support in the Gen AI Studio Playground is a Technology Preview feature only. Technology Preview features are not supported with Red Hat production service level agreements \(SLAs\) and might not be functionally complete. Red Hat does not recommend using them in production. These features provide early access to upcoming product features, enabling customers to test functionality and provide feedback during the development process.

The playground supports the following input types as part of this Technology Preview:

Image upload
:   You can upload a JPG or PNG image for vision inference, up to 10 MB per file. The image is sent directly to the model as visual input for interpretation. One image per conversation is supported. To upload a different image, start a new conversation.

Document upload
:   You can upload PDF, CSV, or TXT files for RAG context, up to 10 MB per file and 10 files maximum. Documents are processed as knowledge sources through vector store embeddings. They are not sent to the model as visual input.

Audio upload
:   You can upload a WAV or MP3 audio file for speech-to-text transcription, up to 10 MB per file. The audio is transcribed by a dedicated Automatic Speech Recognition \(ASR\) model, such as Whisper, that you configure in the playground settings. The transcription text is automatically included in your message when you click **Send**. One audio file per message is supported. You can transcribe audio in multiple messages across the same conversation.

    Audio transcription requires a namespace-deployed or custom-endpoint ASR model with the `audio-transcription` capability. MaaS models are not supported as ASR endpoints.

The playground reads the `opendatahub.io/model-capabilities` annotation from the deployed `InferenceService` or `LLMInferenceService` resource. The playground recognizes two capability values for multimodal input:

`vision`
:   Enables image upload controls in the playground.

`audio-transcription`
:   Enables audio upload controls and makes the model available as a transcription model in playground settings.

Models without the relevant capability do not display the corresponding upload controls.

If the annotation is missing, multimodal upload controls are disabled.

Models with vision or audio transcription capabilities display badge labels in the AI assets endpoints table and the playground model selector.

After you send an image in a conversation, the **Upload image** menu item is disabled for the remainder of that conversation. To upload a different image, click **New Chat** to start a new conversation.

In compare mode, image upload is available when all compared models have the vision capability. If any model lacks vision, image upload is disabled. Document upload is always available in compare mode.

Image upload and document upload serve different purposes and use different processing paths:

-   Image upload sends the image directly to the model for vision inference. The model interprets the visual content and generates a text response.
-   Document upload processes the document through the RAG pipeline, creating embeddings in an inline vector store. The model uses the document content as retrieved context when generating responses.

## Additional resources

-   [Technology Preview Features Support Scope](https://access.redhat.com/support/offerings/techpreview/)
-   [Send an image to a vision model in the playground](sending-an-image-to-a-vision-model-in-the-playground.md)
-   [Upload audio for transcription in the playground](uploading-audio-for-transcription-in-the-playground.md)
-   [Add document context to a playground session](adding-document-context-to-a-playground-session.md)
-   [Model and runtime requirements for the playground](model-and-runtime-requirements-for-the-playground.md)
