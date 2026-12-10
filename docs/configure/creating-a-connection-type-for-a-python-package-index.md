---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Create a connection type for a Python package index {#creating-a-connection-type-for-a-python-package-index}

As an OpenShift AI administrator, you can create a connection type that configures a custom Python package index URL for workbench users. When users add this connection to a workbench, the `PIP_INDEX_URL` environment variable is set automatically, directing pip to use the specified package index instead of the default Red Hat Python index.

## Prerequisites

-   You have logged in to OpenShift AI as a user with OpenShift AI administrator privileges.
-   You know the URL of the Python package index that you want to configure for users.

## Procedure

1.  From the OpenShift AI dashboard, click **Settings** → **Environment setup** → **Connection types**.

    The **Connection types** page opens, displaying the available connection types.

2.  Click **Create connection type**.

3.  In the **Create connection type** form, configure the following settings:

    1.  In the **Connection type name** field, enter a name, such as `Python package index`.

    2.  Optional: In the **Connection type description** field, enter a description, such as `Configures the Python package index URL for pip`.

    3.  In the **Category** field, select **URI**.

    4.  Check the **Enable users in your organization to use this connection type when adding connections** option to make the connection type available to users immediately.

4.  In the **Fields** section, click **Add field** and configure the field with the following settings:

    1.  In the **Name** field, enter a name, such as `Package index URL`.

    2.  From the **Type** list, select **URI**.

    3.  In the **Environment variable** field, enter `PIP_INDEX_URL`.

    4.  Optional: In the **Default value** field, enter the URL of the package index that you want to use as a default for users.

    5.  Optional: Select the **Field is required** checkbox to make the field required.

5.  Click **Preview** to verify that the connection form is displayed as expected.

6.  Click **Create**.

    !!! note
        If the index uses HTTP or a certificate that pip does not trust, add a `PIP_TRUSTED_HOST` field by repeating step 4 before creating the connection type.


## Verification

1.  On the **Settings** → **Environment setup** → **Connection types** page, verify that the new connection type is displayed in the list.
2.  To verify that the connection type works:
    1.  Add a connection of this type to a workbench. For more information, see [Adding a connection to your project](../develop/adding-a-connection-to-your-project.md).

        Updating the workbench connection configuration restarts the workbench.

    2.  After the workbench restarts, open a terminal in the workbench and confirm that the `PIP_INDEX_URL` environment variable is set:

        ```terminal
        $ echo "$PIP_INDEX_URL"
        ```


## Additional resources

-   [Creating a connection type](creating-a-connection-type.md)
-   [Adding a connection to your project](../develop/adding-a-connection-to-your-project.md)
