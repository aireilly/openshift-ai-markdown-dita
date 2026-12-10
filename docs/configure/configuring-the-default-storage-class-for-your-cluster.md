---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Configure the default storage class for your cluster {#configuring-the-default-storage-class-for-your-cluster}

As an OpenShift AI administrator, you can configure the default storage class for OpenShift AI to be different from the default storage class in OpenShift.

## Prerequisites

-   You have logged in to OpenShift AI as a user with OpenShift AI administrator privileges.

## Procedure

1.  From the OpenShift AI dashboard, click **Settings** → **Cluster settings** → **Storage classes**.

    The **Storage classes** page opens, displaying the storage classes for your cluster as defined in OpenShift.

2.  If the storage class that you want to set as the default is not enabled, on the row containing the storage class, click the toggle in the **Enable** column.

3.  To set a storage class as the default for OpenShift AI, on the row containing the storage class, select **Set as default**.


## Verification

-   When a user adds cluster storage to a project or workbench, the default storage class that you configured is automatically selected.

## Additional resources

-   [Storage classes in OpenShift](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/storage/understanding-persistent-storage#pvc-storage-class_understanding-persistent-storage)
