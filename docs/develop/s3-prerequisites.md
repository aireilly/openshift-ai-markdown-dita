---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Prerequisites for S3-compatible object storage {#s3-prerequisites}

Before working with data in an S3-compatible object store, ensure that you meet the following prerequisites.

-   You have created a workbench in OpenShift AI. For more information, see [Create a workbench and select an IDE](creating-a-workbench-select-ide.md).
-   You have access to an S3-compatible object store.
-   You have the credentials for your S3-compatible object storage account.
    -   Your S3-compatible storage credentials are scoped to only the resources for this specific project. Do not use shared credentials that have access to multiple projects' storage buckets.
-   You have files to work with in your object store.
-   You have configured a connection for your workbench based on the credentials of your S3-compatible storage account. For more information, see [Use connections](using-connections.md).
