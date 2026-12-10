---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Prepare documents for AutoRAG {#prepare-autorag-documents}

Prepare a document collection that contains the information your RAG application must retrieve. Store the files in S3-compatible object storage or upload them while configuring an optimization run.

## Prerequisites

-   You have access to the source material for your use case.
-   You have an S3-compatible object storage connection in your project.

## Procedure

1.  Select files that contain the information needed to answer your evaluation questions.

    Use one of the following file formats:

    -   Documents: PDF, DOCX, PPTX, Markdown, HTML, plain text, OpenDocument Text, OpenDocument Presentation, AsciiDoc, LaTeX, EPUB, EML, MSG, Markdown \(Quarto\), R Markdown, or XHTML
    -   Images: JPG, JPEG, PNG, TIFF, or TIF
    -   Audio: MP3, WAV, or M4A

        The file picker shows the accepted extensions.

2.  Check the language and readability of the source material.

    Use foundation and embedding models that support the languages in your documents and evaluation questions. AutoRAG detects the evaluation-question language.

    Optical character recognition \(OCR\) is enabled automatically for PDF, JPG, JPEG, PNG, TIFF, and TIF inputs. OCR uses English and Chinese model bundles and does not detect the document language automatically. The pipeline selects its OCR language from the evaluation-question language. If the document language differs, have the service owner confirm the extraction configuration before relying on the extracted text.

3.  Organize the files in the bucket and record their complete S3 object keys, including folder prefixes. For example, the object key for a policy document might be `documents/policies.pdf`.

    When you select a folder, supported files in nested folders are processed, and unsupported file types are skipped. These keys identify source documents in the evaluation JSON. Keep the keys stable between preparing evaluation data and creating the run.

4.  Choose how to supply the files:

    -   To use files already in object storage, select files or folders while configuring the run.
    -   To upload local files through the dashboard, keep each file at or below 32 MiB. The upload limit is separate from the size of existing S3 objects.

## Verification

-   The selected files are readable and accessible through the S3 connection.
-   You have recorded the source-document keys for use in the evaluation JSON.

## Next steps

-   [Prepare evaluation data for AutoRAG](preparing-test-data-for-autorag.md)

## Additional resources

-   [Create an AutoRAG optimization run](creating-autorag-optimization-run.md)
-   [Index documents for an AutoRAG pattern](index-documents-for-autorag.md)
