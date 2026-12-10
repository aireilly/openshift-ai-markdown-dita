---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Add cluster storage to your project {#adding-cluster-storage-to-your-project}

For projects that require data to be retained, you can add cluster storage to the project. Additionally, you can also connect cluster storage to a specific project’s workbench.

## Prerequisites

-   You have logged in to Red Hat OpenShift AI.
-   You have created a project that you can add cluster storage to.

## Procedure

1.  From the OpenShift AI dashboard, click **Projects**.

    The **Projects** page opens.

2.  Click the name of the project that you want to add the cluster storage to.

    A project details page opens.

3.  Click the **Cluster storage** tab.

4.  Click **Add cluster storage**.

    The **Add cluster storage** dialog opens.

5.  In the **Name** field, enter a unique name for the cluster storage.

6.  Optional: In the **Description** field, enter a description for the cluster storage.

7.  From the **Storage class** list, select the type of cluster storage.

    !!! note
        You cannot change the storage class after you add the cluster storage to the project.

8.  For storage classes that support multiple access modes, select an **Access mode** to define how the volume can be accessed. For more information, see [Persistent storage for workbenches](../configure/about-persistent-storage.md).

    Only the access modes that have been enabled for the storage class by your cluster and OpenShift AI administrators are visible.

9.  In the **Persistent storage size** section, specify a new size in gibibytes or mebibytes.

10. Optional: If you want to connect the cluster storage to an existing workbench:

    1.  In the **Workbench connections** section, click **Add workbench**.

    2.  In the **Name** field, select an existing workbench from the list.

    3.  In the **Path format** field, select **Standard** if your storage directory begins with `/opt/app-root/src`, otherwise select **Custom**.

    4.  In the **Mount path** field, enter the path to a model or directory within a container where a volume is mounted and accessible. The path must consist of lowercase alphanumeric characters or `-`. Use `/` to indicate subdirectories.

11. Click **Add storage**.


## Verification

-   The cluster storage that you added is displayed on the **Cluster storage** tab for the project.
-   A new persistent volume claim \(PVC\) is created with the storage size that you defined.
-   The persistent volume claim \(PVC\) is visible as an attached storage on the **Workbenches** tab for the project.
