---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Gen AI Studio {#gen-ai-studio-technology-preview-features}

Gen AI Studio in Red Hat OpenShift AI 3.6 includes the following technology preview features.

Document attachments in the Gen AI Studio playground
:   You can now attach text-based documents to a chat message in the Gen AI Studio playground, and then ask the model questions about the content. You can attach PDF, DOCX, PPTX, CSV, Markdown, and plain text files of up to 50 MB each. The playground extracts the text from each document and adds it to the model request. As a result, document attachments work with any deployed model, including models that do not support multimodal input.

    Attached documents stay available for follow-up questions for the rest of the conversation. You can view the text that the playground extracts from each attachment. If the extracted text exceeds the context window of the selected model, the playground shows an error in the chat.
