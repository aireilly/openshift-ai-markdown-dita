---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Prepare the cluster {#prepare-the-cluster}

Configure your OpenShift cluster’s registry access and namespace structures before installing OpenShift AI, so you can ensure all infrastructure prerequisites are in place for a disconnected deployment.

## How OpenShift AI supports cluster preparation {#_how_openshift_ai_supports_cluster_preparation .section}

OpenShift AI documents the specific images, requirements, and namespace configurations needed for a disconnected installation. You complete these preparation tasks before installing the Operator.

To prepare the cluster:

-   Mirror required container images to a private registry so that the disconnected cluster can pull Operator and component images without internet access.
-   Configure custom namespaces if your organization requires specific naming conventions or access controls for OpenShift AI components.
