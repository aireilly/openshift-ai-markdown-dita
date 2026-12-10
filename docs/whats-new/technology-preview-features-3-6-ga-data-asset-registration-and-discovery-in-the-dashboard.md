---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Data Registry {#technology-preview-features-3-6-ga-data-asset-registration-and-discovery-in-the-dashboard}

Data Registry in Red Hat OpenShift AI 3.6 includes the following technology preview features.

Data asset registration and discovery in the dashboard
:   In OpenShift AI 3.6, you can register, browse, search, and filter data assets in the dashboard as a Technology Preview. Asset detail views display the information provided during registration, including descriptions, formats, locations, schemas, and labels. You can organize tabular and unstructured assets into collections, search across collections within the current project, and inspect asset metadata. Asset visibility and operations follow namespace-scoped access permissions, helping team members discover registered data without manually exchanging storage paths.

    Administrators enable the Data Registry backend through the DataScienceCluster custom resource. When registering an asset, you can reference an existing OpenShift AI connection or select an eligible Data Connect Hub connection when Data Connect Hub is enabled. Data Connect Hub remains a Developer Preview. The Data Registry stores metadata and connection references, not data content or credentials; it does not ingest, copy, or preview the underlying data. Cross-namespace search is not included in this preview.
