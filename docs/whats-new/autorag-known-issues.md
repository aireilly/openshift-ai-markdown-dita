---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# AutoRAG {#autorag-known-issues}

AutoRAG in Red Hat OpenShift AI 3.6 has the following known issues.

Local file uploads fail with affected NetApp ONTAP S3 endpoints in AutoRAG and AutoML
:   When you use an S3-compatible data connection to an affected NetApp ONTAP S3 endpoint, uploading a local file in AutoRAG or AutoML can fail with a `400 InvalidArgument` error. Files that already exist in the same S3 bucket can still be selected.

:   **Workaround:** Set `AWS_S3_DISABLE_UPLOAD_CHECKSUM_TRAILERS=true` on the data connection Secret. If `AWS_S3_UPLOAD_CHECKSUM_ALGORITHM` is set, remove it first because the two settings cannot be combined. This setting is required for endpoints that reject optional streaming checksum trailers; it is not enabled by default in OpenShift AI 3.6.
