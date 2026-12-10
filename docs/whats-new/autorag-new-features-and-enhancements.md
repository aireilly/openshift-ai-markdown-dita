---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# AutoRAG {#autorag-new-features-and-enhancements}

AutoRAG in Red Hat OpenShift AI 3.6 includes the following new features and enhancements.

AutoRAG is generally available
:   AutoRAG is generally available in Red Hat OpenShift AI 3.6. You can compare retrieval-augmented generation \(RAG\) configurations against evaluation questions and expected answers, then index your documents and test the configuration you select. AutoRAG supports Milvus and PGVector vector databases for this workflow.

    AutoRAG 3.6 GA does not support reusing Technology Preview runs, pipeline definitions, or vector-store configurations. After your administrator makes the GA pipelines available, prepare your connections and evaluation data, and create a new optimization run.

    Graph-based retrieval and application deployment remain Technology Preview capabilities.

Models-as-a-Service integration in AutoRAG
:   You can select foundation and embedding models available through Models-as-a-Service \(MaaS\) when creating an AutoRAG optimization run. Use model access configured by your administrator or service owner to compare configurations that use different models.

Text extraction from scanned documents and images in AutoRAG
:   You can use scanned PDFs and JPG, JPEG, PNG, TIFF, and TIF images as source material for AutoRAG without manually extracting their text. AutoRAG applies optical character recognition \(OCR\) automatically to these inputs. OCR uses English and Chinese model bundles, with the OCR language selected from the evaluation-question language.

Audio files as AutoRAG source material
:   You can include MP3, WAV, and M4A recordings in AutoRAG source material. AutoRAG transcribes the audio and processes the resulting text so that you can use information from recordings in your retrieval-augmented generation \(RAG\) workflow.
