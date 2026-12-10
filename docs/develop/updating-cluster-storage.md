---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Update cluster storage {#updating-cluster-storage}

If your data science work requires you to change the identifying information of a project’s cluster storage or the workbench that the storage is connected to, you can update your project’s cluster storage to change these properties.

## Prerequisites

-   You have logged in to Red Hat OpenShift AI.
-   You have created a project that contains cluster storage.

## About this task

!!! note
    You cannot directly change the **storage class** for cluster storage that is already configured for a workbench or project. To switch to a different storage class, you need to migrate your data to a new cluster storage instance that uses the required storage class. For more information, see [Changing the storage class for an existing cluster storage instance](changing-the-storage-class-for-an-existing-cluster-storage-instance.md).

## Procedure

1.  From the OpenShift AI dashboard, click **Projects**.

    The **Projects** page opens.

2.  Click the name of the project whose storage you want to update.

    A project details page opens.

3.  Click the **Cluster storage** tab.

4.  Click the action menu \(**⋮**\) beside the storage that you want to update and then click **Edit storage**.

    The **Update cluster storage** page opens.

5.  Optional: Edit the **Name** field to change the display name for your storage.

6.  Optional: Edit the **Description** field to change the description of your storage.

7.  Optional: In the **Persistent storage size** section, specify a new size in gibibytes or mebibytes.

    Note that you can only increase the storage size. Updating the storage size restarts the workbench and makes it unavailable for a period of time that is usually proportional to the size change.

8.  Optional: If you want to connect the cluster storage to a different workbench:

    1.  In the **Workbench connections** section, click **Add workbench**.

    2.  In the **Name** field, select an existing workbench from the list.

    3.  In the **Path format** field, select **Standard** if your storage directory begins with `/opt/app-root/src`, otherwise select **Custom**.

    4.  In the **Mount path** field, enter the path to a model or directory within a container where a volume is mounted and accessible. The path must consist of lowercase alphanumeric characters or `-`. Use `/` to indicate subdirectories.

9.  Click **Update storage**.

    If you increased the storage size, the workbench restarts and is unavailable for a period of time that is usually proportional to the size change.


## Verification

-   The storage that you updated is displayed on the **Cluster storage** tab for the project.
