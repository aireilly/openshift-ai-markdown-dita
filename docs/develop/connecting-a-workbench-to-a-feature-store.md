---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Connect a workbench to a Feature Store instance {#connecting-a-workbench-to-a-feature-store}

You can connect your workbench to one or more Feature Store instances to avoid manual configuration and access features for your models. The list shows only instances your permissions allow.

## Prerequisites

-   You are logged in to the OpenShift AI dashboard.
-   You have the necessary permissions to view the Feature Store instances you intend to connect.
-   A Feature Store instance is deployed and available in your OpenShift cluster.

## Procedure

1.  In the OpenShift AI dashboard, click **Data Science Projects**.

2.  Click the name of the project that contains the workbench you want to configure.

3.  Perform one of the following actions:

    -   Create a new workbench: In the workbenches section, click **Create workbench**.
    -   Edit an existing workbench: In the workbenches section, click the **More options** icon \(⋮\) beside the workbench name and click **Edit workbench**.
4.  Scroll to the **Connected feature stores** section.

5.  Select one or more available Feature Store instances from the **Select Feature Store** list.

    The dropdown displays the following information for each available instance:

    -   **Name**: The name of the Feature Store instance.
    -   **Namespace**: The namespace where the instance is deployed.
    -   **Permission level**: Your access level for the instance. For details about the available permission types, see [Feast permissions](https://docs.feast.dev/getting-started/concepts/permission).
6.  Follow the instructions in the **Example code** dialog box under the **Feature Store selection** dropdown menu.

7.  Click **Create workbench** or **Update workbench**.

    The workbench starts with the Feature Store configuration files automatically mounted. Use the example configuration file in the Verification section to connect to the Feature Store instance and start pushing or fetching features in your notebooks.


## Verification

After the workbench starts, verify the connection by using one of the following methods:

-   **Dashboard verification**: Navigate to the workbench details page and confirm that the connected Feature Store instances appear in the **Connected feature stores** section. Verify that each instance shows the correct name, namespace, and permission level.
-   **Code verification**: Open the workbench notebook and run the following Python code to verify that the Feature Store client configuration is correctly mounted:

    ```python
    from feast import FeatureStore
    
    fs = FeatureStore(fs_yaml_file='feast-configs/<my_project>')
    fs.list_feature_views()
    ```

    where:

    `<my_project>`
    :   Specifies the name of the Feast project configuration file that the Feast operator mounted. The file name corresponds to the Feast project name configured in the FeatureStore custom resource. To discover the file name, run `ls feast-configs/` in a notebook cell.


## Additional resources

-   [Feature Store configuration reference](#reference-feature-store-configuration-details_%7Bcontext%7D)
-   [Feast documentation](https://docs.feast.dev/)
