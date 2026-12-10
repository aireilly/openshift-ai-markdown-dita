---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# \(Optional\) Enable AI pipelines {#t-hhd-enabling-ai-pipelines}

AI pipelines are optional. If you do not intend to use Kubeflow Pipelines, you can skip ahead to [Give project permissions](t-hhd-giving-project-permissions.md).

## Prerequisites

-   You have set up a data connection with a **Pipeline Artifacts** bucket, as described in [Connect to your data](t-hhd-connecting-to-your-data.md).

## About this task

With AI pipelines, you can schedule and automate the execution of notebooks and Python code without having to manually run them in a workbench. In this tutorial, you will use a pipeline to ingest documents into a vector store for RAG.

## Procedure

1.  In the OpenShift AI dashboard, navigate to your project page and click the **Pipelines** tab.

2.  Click **Configure pipeline server**.

    ![Create pipeline server button](../images/t-hhd-ds-project-create-pipeline-server.png)

3.  In the **Configure pipeline server** form, click **Autofill from connection** and then click **Pipeline Artifacts**.

    The **Configure pipeline server** form fills with credentials for the connection.

    ![Selecting the Pipeline Artifacts connection](../images/t-hhd-ds-project-create-pipeline-server-form.png)

4.  In the **Advanced Settings** section, leave the default values.

5.  Click **Configure pipeline server**.

6.  Wait until the loading spinner disappears and **Start by importing a pipeline** is displayed.

    !!! important
        You must wait until the pipeline configuration is complete before you continue and create your workbench. If you create your workbench before the pipeline server is ready, your workbench cannot submit pipelines to it.

    !!! note
        If the configuration takes a while or appears stuck, click **View progress and event logs** to see the current status.

        If you have waited more than 5 minutes and the pipeline server configuration does not complete, you can click **Cancel pipeline server setup** and create it again.

        You can also ask your OpenShift AI administrator to verify that they applied self-signed certificates on your cluster as described in [Working with certificates](https://docs.redhat.com/en/documentation/red_hat_openshift_ai_self-managed/latest/html/installing_and_uninstalling_openshift_ai_self-managed/working-with-certificates_certs) \(Self-Managed\).


## Verification

1.  Navigate to the **Pipelines** tab for the project.
2.  Next to **Import pipeline**, click the action menu \(⋮\) and then select **Manage pipeline server configuration**.

    ![Manage pipeline server configuration](../images/t-hhd-ds-project-pipeline-server-view.png)

    An information box opens and displays the object storage connection information for the pipeline server.


## Next steps

Before you deploy a model, give your project the permissions it needs in [Give project permissions](t-hhd-giving-project-permissions.md).
