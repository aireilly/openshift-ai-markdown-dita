---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Configure storage class settings {#configuring-storage-class-settings}

As an OpenShift AI administrator, you can manage the following OpenShift cluster storage class settings for use within OpenShift AI:

## Prerequisites

-   You have logged in to OpenShift AI as a user with OpenShift AI administrator privileges.

## About this task

-   Display name
-   Description
-   Access modes
-   Whether users can use the storage class when creating or editing cluster storage

These settings do not impact the storage class within OpenShift.

## Procedure

1.  From the OpenShift AI dashboard, click **Settings** → **Cluster settings** → **Storage classes**.

    The **Storage classes** page opens, displaying the storage classes for your cluster as defined in OpenShift.

2.  To enable or disable a storage class for users, on the row containing the storage class, click the toggle in the **Enable** column.

3.  To edit a storage class, on the row containing the storage class, click the action menu \(⋮\) and then select **Edit**.

    The **Edit storage class details** dialog opens.

4.  Optional: In the **Display Name** field, update the name for the storage class. This name is used only in OpenShift AI and does not impact the storage class within OpenShift.

5.  Optional: In the **Description** field, update the description for the storage class. This description is used only in OpenShift AI and does not impact the storage class within OpenShift.

6.  For storage classes that support multiple access modes, select an **Access mode** to define how the volume can be accessed. For more information, see [About persistent storage](about-persistent-storage.md).

    !!! note
        A warning is displayed if you request an access mode with unknown support, but you can continue to select **Save** to create the storage class with the selected access mode. Only the access modes that have been enabled for the storage class by cluster and OpenShift AI administrators are visible.

7.  Click **Save**.


## Verification

-   If you enabled a storage class, the storage class is available for selection when a user adds cluster storage to a project or workbench.
-   If you disabled a storage class, the storage class is not available for selection when a user adds cluster storage to a project or workbench.
-   If you edited a storage class name, the updated storage class name is displayed when a user adds cluster storage to a project or workbench.

## Additional resources

-   [Storage classes in OpenShift](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/storage/understanding-persistent-storage#pvc-storage-class_understanding-persistent-storage)
