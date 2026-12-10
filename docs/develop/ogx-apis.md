---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# OGX APIs {#ogx-apis}

You can use the following APIs from OGX for AI actions.

## Supported OGX APIs in OpenShift AI {#_supported_ogx_apis_in_openshift_ai .section}

**File Processors API** \* **Endpoint:**`/v1alpha/file-processors`. \* **Providers:** All file processor backends deployed through OpenShift AI. \* **Support level:** Developer Preview

The File Processors API converts various document types into vector-ready chunks using configurable extraction backends, including Docling, PyPDF, and others. You can upload a document in your file storage and the API returns structured chunks.

**Datasets\_IO API** \* **Endpoint:**`/v1alpha/datasetio`. \* **Providers:** All dataset\_io backends deployed through OpenShift AI. \* **Support level:** Technology Preview.

The Dataset\_IO API manages the input and output of datasets and their content.

**Inference API** \* **Endpoint:**`/v1alpha/inference`. \* **Providers:** All inference backends deployed through OpenShift AI. \* **Support level:** Developer Preview.

!!! warning
    The majority of the Inference API is deprecated. The Inference providers use the Completions and Chat Completions APIs now.

The Inference API enables conversational, message-based interactions with models served by OGX in OpenShift AI.

**Tool Runtime API** \* **Endpoint:**`/v1/tool-runtime`. \* **Providers:** All tool runtime backends deployed through OpenShift AI. \* **Support level:** Developer Preview.

The Tool Runtime API allows a model to dynamically call a tool at runtime.

**Vector\_IO API** \* **Endpoint:**`/v1/vector-io`. \* **Providers:** All vector\_io backends deployed through OpenShift AI. \* **Support level:** Developer Preview.

The Vector\_IO API allows you to manage and query vector embeddings: numeric representations of data.
