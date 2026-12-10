---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Data Registry {#technology-preview-features-3-6-ga-data-registry-api-for-data-asset-registration-and-discovery}

Data Registry in Red Hat OpenShift AI 3.6 includes the following technology preview features.

Data Registry API for data asset registration and discovery
:   In OpenShift AI 3.6, the Data Registry API is available as a Technology Preview. You can register and manage metadata for structured data assets, such as tables and CSV or Parquet datasets, and unstructured document collections stored in S3-compatible storage. You can organize assets into collections, retrieve schema and location information, and search by metadata, descriptions, and tags. The API provides a subset of Iceberg REST Catalog endpoints, with extensions for non-Iceberg assets and document collections. Access is scoped to individual OpenShift projects and controlled through Kubernetes role-based access control \(RBAC\). The registry stores metadata and references to data; it does not ingest or copy the underlying data.
