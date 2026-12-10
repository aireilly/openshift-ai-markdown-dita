---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Create a connection type {#creating-a-connection-type}

As an OpenShift AI administrator, you can create a connection type for users in your organization.

## Prerequisites

-   You have logged in to OpenShift AI as a user with OpenShift AI administrator privileges.
-   You know the environment variables that are required or optional for the connection type that you want to create.

## About this task

You can create a new connection type as described in this procedure or you can create a copy of an existing connection type and edit it, as described in [Duplicating a connection type](duplicating-a-connection-type.dita).

## Procedure

1.  From the OpenShift AI dashboard, click **Settings** → **Environment setup** → **Connection types**.

    The **Connection types** page opens, displaying the available connection types.

2.  Click **Create connection type**.

3.  In the **Create connection type** form, enter the following information:

    1.  Enter a name for the connection type.

        A resource name is generated based on the name of the connection type. A resource name is the label for the underlying resource in OpenShift.

    2.  Optionally, edit the default resource name. Note that you cannot change the resource name after you create the connection type.

    3.  Optionally, in the **Connection type description** field, provide a description of the connection type.

    4.  Specify at least one category label. By default, the category labels are database, model registry, object storage, and URI. Optionally, you can create a new category by typing the new category label in the field. You can specify more than one category.

        The category label is for descriptive purposes only. It allows you and the users in your origanization to sort the available connection types when viewing them in the OpenShift AI dashboard interface.

    5.  Check the **Enable users in your organization to use this connection type when adding connections"** option if you want the connection type to appear in the list of connections available to users, for example, when they configure a workbench, a model server, or a pipeline.

        Note that you can also enable/disable the connection type after you create it.

    6.  For the **Fields** section, add the fields and section headings that you want your users to see in the form when they add a connection to a project resource \(such as a workbench or a model server\).

        Note that the connection name and description fields are included by default, so you do not need to add them.

        -   Optionally, select a model serving compatible type to automatically add the fields required to use its corresponding model serving method.
        -   Click **Add field** to add a field to prompt users to input information, and optionally assign default values to those fields.
        -   Click **Add section heading** to organize the fields under headings.
4.  Click **Preview** to open a preview of the connection form as it will appear to your users.

5.  Click **Create**.


## Verification

1.  On the **Settings** → **Environment setup** → **Connection types** page, the new connection type is displayed in the list.
