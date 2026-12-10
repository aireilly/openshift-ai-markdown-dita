---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# \(Optional\) Create connections to your own S3-compatible object storage {#t-fdt-creating-connections-to-storage}

If you have existing S3-compatible storage, you can create connections to your own storage buckets instead of using the automated script for local object storage.

## Prerequisites

To create connections to your existing S3-compatible storage buckets, you need the following credential information for the storage buckets:

-   Endpoint URL
-   Access key
-   Secret key
-   Region
-   Bucket name

If you do not have this information, contact your storage administrator.

## About this task

!!! note
    Skip this procedure if you completed the steps in [Run an automated script for local object storage](t-fdt-running-a-script-to-install-storage.md).

If you have existing S3-compatible storage buckets that you want to use for this tutorial, you must create a connection to one storage bucket for saving your data and models. If you want to complete the pipelines section of this tutorial, create another connection to a different storage bucket for saving pipeline artifacts.

When you create a connection to storage in a production-ready project, follow these security guidelines:

-   Store credentials in secrets rather than plaintext.
-   Use least-privilege access policies for S3 buckets.
-   Rotate access keys periodically.

## Procedure

1.  Create a connection for saving your data and models:

    1.  In the OpenShift AI dashboard, navigate to the page for your project.

    2.  Click the **Connections** tab, and then click **Create connection**.

        ![Add connection](../images/t-fdt-ds-project-add-dc.png)

    3.  In the **Add connection** modal, for the **Connection type** select **S3 compatible object storage - v1**.

    4.  Complete the **Add connection** form and name your connection **My Storage**. This connection is for saving your personal work, including data and models.

        ![Add my storage form](../images/t-fdt-ds-project-my-storage-form.png)

    5.  Click **Create**.

2.  Create a connection for saving pipeline artifacts:

    !!! note
        If you do not intend to complete the pipelines section of the tutorial, you can skip this step.

    1.  Click **Add connection**.

    2.  Complete the form and name your connection **Pipeline Artifacts**.

        ![Add pipeline artifacts form](../images/t-fdt-ds-project-pipeline-artifacts-form.png)

    3.  Click **Create**.


## Verification

In the **Connections** tab for the project, check to see that your connections are listed.

![List of project connections](../images/t-fdt-ds-project-connections.png)

!!! important
    If your cluster uses self-signed certificates, your OpenShift AI administrator might need to provide a certificate authority \(CA\) to securely connect to the S3 object storage, as described in [Accessing S3-compatible object storage with self-signed certificates](../develop/accessing-s3-compatible-object-storage-with-self-signed-certificates.md) \(Self-Managed\).

## Next steps

-   Decide whether you want to complete the pipelines section of this tutorial. With OpenShift AI pipelines, you can automate the execution of your notebooks and Python code. You can run long training jobs or retrain your models on a schedule without having to manually run them in a notebook.

    If you want to complete the pipelines section of this tutorial, go to [Enable AI pipelines](t-fdt-enabling-ai-pipelines.md).

-   Decide whether you want to complete the *Distribute training with the Training Operator* section of this tutorial. In that section, you implement a distributed training job by using Kueue for managing job resources.

    If you want to complete the *Distribute training with the Training Operator* section of this tutorial, go to [Set up Kueue resource](t-fdt-setting-up-kueue-resources.md).

-   Otherwise, skip to [Create a workbench](t-fdt-creating-a-workbench.md).
