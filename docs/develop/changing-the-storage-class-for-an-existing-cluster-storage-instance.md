---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Change the storage class for an existing cluster storage instance {#changing-the-storage-class-for-an-existing-cluster-storage-instance}

When you create a workbench with cluster storage, the cluster storage is tied to a specific storage class. Later, if your data science work requires a different storage class, or if the current storage class has been deprecated, you cannot directly change the storage class on the existing cluster storage instance. Instead, you must migrate your data to a new cluster storage instance that uses the storage class that you want to use.

## Prerequisites

-   You have logged in to Red Hat OpenShift AI.
-   You have created a workbench or project that contains cluster storage.

## Procedure

1.  Stop the workbench with the storage class that you want to change.

    1.  From the OpenShift AI dashboard, click **Projects**.

        The **Projects** page opens.

    2.  Click the name of the project with the cluster storage instance that uses the storage class you want to change.

        The project details page opens.

    3.  Click the **Workbenches** tab.

    4.  In the **Status** column for the relevant workbench, click **Stop**.

        Wait until the **Status** column for the relevant workbench changes from **Running** to **Stopped**.

2.  Add a new cluster storage instance that uses the needed storage class.

    1.  Click the **Cluster storage** tab.

    2.  Click **Add cluster storage**.

        The **Add cluster storage** dialog opens.

    3.  Enter a **name** for the cluster storage.

    4.  Optional: Enter a **description** for the cluster storage.

    5.  Select the needed **storage class** for the cluster storage.

    6.  For storage classes that support multiple access modes, select an **Access mode** to define how the volume can be accessed. For more information, see [Persistent storage for workbenches](../configure/about-persistent-storage.md).

        Only the access modes that have been enabled for the storage class by your cluster and OpenShift AI administrators are visible.

    7.  Under **Persistent storage size**, enter a size in gibibytes or mebibytes.

    8.  In the **Workbench connections** section, click **Add workbench**.

    9.  In the **Name** field, select an existing workbench from the list.

    10. In the **Path format** field, select **Standard** if your storage directory begins with `/opt/app-root/src`, otherwise select **Custom**.

    11. In the **Mount path** field, enter the path to a model or directory within a container where a volume is mounted and accessible. For example, `backup`.

    12. Click **Add storage**.

3.  Copy the data from the existing cluster storage instance to the new cluster storage instance.

    1.  Click the **Workbenches** tab.

    2.  In the **Status** column for the relevant workbench, click **Start**.

    3.  When the workbench status is **Running**, click **Open** to open the workbench.

    4.  In JupyterLab, click **File** → **New** → **Terminal**.

    5.  Copy the data to the new storage directory. Replace *&lt;mount\_folder\_name&gt;* with the storage directory of your new cluster storage instance.

        ```
        cp -avO --exclude='/opt/app-root/src/__<mount_folder_name>__' /opt/app-root/src/ /opt/app-root/src/__<mount_folder_name>__/
        ```

        For example:

        ```
        cp -avO --exclude='/opt/app-root/src/backup' /opt/app-root/src/ /opt/app-root/src/backup/
        ```

    6.  After the data has finished copying, log out of JupyterLab.

4.  Stop the workbench.

    1.  Click the **Workbenches** tab.

    2.  In the **Status** column for the relevant workbench, click **Stop**.

        Wait until the **Status** column for the relevant workbench changes from **Running** to **Stopped**.

5.  Remove the original cluster storage instance from the workbench.

    1.  Click the **Cluster storage** tab.

    2.  Click the action menu \(**⋮**\) beside the existing cluster storage instance, and then click **Edit storage**.

    3.  Under **Existing connected workbenches**, remove the workbench.

    4.  Click **Update**.

6.  Update the mount folder of the new cluster storage instance by removing it and re-adding it to the workbench.

    1.  On the **Cluster storage** tab, click the action menu \(**⋮**\) beside the new cluster storage instance, and then click **Edit storage**.

    2.  Under **Existing connected workbenches**, remove the workbench.

    3.  Click **Update**.

    4.  Click the **Workbenches** tab.

    5.  Click the action menu \(**⋮**\) beside the workbench and then click **Edit workbench**.

    6.  In the **Cluster storage** section, under **Use existing persistent storage**, select the new cluster storage instance.

    7.  Click **Update workbench.**

7.  Restart the workbench.

    1.  Click the **Workbenches** tab.

    2.  In the **Status** column for the relevant workbench, click **Start**.

8.  Optional: The initial cluster storage that uses the previous storage class is still visible on the **Cluster storage** tab. If you no longer need this cluster storage \(for example, if the storage class is deprecated\), you can delete it.

9.  Optional: You can delete the mount folder of your new cluster storage instance \(for example, the `backup` folder\).


## Verification

-   On the **Cluster storage** tab for the project, the new cluster storage instance is displayed with the needed storage class in the **Storage class** column and the relevant workbench in the **Connected workbenches** column.
-   On the **Workbenches** tab for the project, the new cluster storage instance is displayed for the workbench in the **Cluster storage** section and has the mount path: `/opt/app-root/src`.
