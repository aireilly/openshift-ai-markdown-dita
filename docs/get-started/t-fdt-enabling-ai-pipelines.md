---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# \(Optional\) Enable AI pipelines {#t-fdt-enabling-ai-pipelines}

You must prepare your tutorial environment to use AI pipelines.

## Prerequisites

-   You have installed local object storage buckets and created connections, as described in [Configure storage credentials](t-fdt-storing-data-with-connections.md).

## About this task

!!! note
    If you do not intend to complete the pipelines section of this tutorial, you can skip to the next section, [Set up Kueue resource](t-fdt-setting-up-kueue-resources.md).

Later in this tutorial, you implement an example pipeline by using the JupyterLab Elyra extension. Elyra enables you to create a visual, end-to-end pipeline workflow that runs in OpenShift AI.

## Procedure

1.  In the OpenShift AI dashboard, on the **Fraud Detection** page, click the **Pipelines** tab.

2.  Click **Configure pipeline server**.

    ![Create pipeline server button](../images/t-fdt-ds-project-create-pipeline-server.png)

3.  In the **Configure pipeline server** form, click **Autofill from connection** and then click **Pipeline Artifacts**.

    The **Configure pipeline server** form fills with credentials for the connection.

    ![Selecting the Pipeline Artifacts connection](../images/t-fdt-ds-project-create-pipeline-server-form.png)

4.  In the **Advanced Settings** section, leave the default values.

    Note that the **Automatically detect and connect to MLflow** option is enabled, by default. OpenShift AI uses MLflow for pipeline experiment tracking. This option specifies to automatically track pipeline runs for this project.

5.  Click **Configure pipeline server**.

6.  Wait until the loading spinner disappears and **Start by importing a pipeline** is displayed.

    !!! important
        You must wait until the pipeline configuration is complete before you continue and create your workbench. If you create your workbench before the pipeline server is ready, your workbench cannot submit pipelines to it.

    1.  You can click **View progress and event logs**.

        If you have waited more than 5 minutes, and the pipeline server configuration does not complete, you can click **Cancel pipeline server setup** and create it again.

        You can also ask your OpenShift AI administrator to verify that they applied self-signed certificates on your cluster as described in

        [Secure OpenShift AI connections and communications with certificates](../secure/header-rhoai-3-secure-connections.md).


## Verification

1.  Navigate to the **Pipelines** tab for the project.
2.  Next to **Import pipeline**, click the action menu \(⋮\) and then select **Manage pipeline server configuration**.

    ![Manage pipeline server configuration](../images/t-fdt-ds-project-pipeline-server-view.png)

    An information box opens and displays the object storage connection information for the pipeline server.


## Next steps

If you want to complete the *Distribute training with the Training Operator* section of this tutorial, go to [Set up Kueue resource](t-fdt-setting-up-kueue-resources.md).

Otherwise, skip to [Create a workbench](t-fdt-creating-a-workbench.md).
