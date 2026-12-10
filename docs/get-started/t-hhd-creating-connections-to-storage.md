---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# \(Optional\) Create connections to your own S3-compatible object storage {#t-hhd-creating-connections-to-storage}

If you have existing S3-compatible storage buckets that you want to use for this tutorial, create connections to two different storage buckets: one for the documents that the RAG pipeline ingests, and one for pipeline artifacts.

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
    Skip this procedure if you completed the steps in [Install local object storage with a script](t-hhd-running-a-script-to-install-storage.md).

You need these connections only if you want to complete the pipelines section of this tutorial, including [Ingest documents with a pipeline](t-hhd-ingesting-documents-with-a-pipeline.md).

When you create a connection to storage in a production-ready project, follow these security guidelines:

-   Store credentials in secrets rather than plaintext.
-   Use least-privilege access policies for S3 buckets.
-   Rotate access keys periodically.

## Procedure

1.  Create a connection for the documents that the RAG pipeline ingests:

    !!! note
        If you do not intend to complete the pipelines section of the tutorial, you can skip this step.

    1.  In the OpenShift AI dashboard, navigate to the page for your project.

    2.  Click the **Connections** tab, and then click **Create connection**.

    3.  In the **Create connection** modal, for the **Connection type** select **S3 compatible object storage - v1**.

    4.  Complete the form and name your connection **Data**.

    5.  Click **Create**.

2.  If you want to complete [Ingest documents with a pipeline](t-hhd-ingesting-documents-with-a-pipeline.md), download the [it\_facilities\_guide.pdf](https://github.com/rh-aiservices-bu/hospital-helpdesk/raw/main/it_facilities_guide.pdf) file and upload it to the bucket for your **Data** connection.

3.  Create a connection for saving pipeline artifacts:

    !!! note
        If you do not intend to complete the pipelines section of the tutorial, you can skip this step.

    1.  Click **Create connection**.

    2.  In the **Create connection** modal, for the **Connection type** select **S3 compatible object storage - v1**.

    3.  Complete the form and name your connection **Pipeline Artifacts**.

        ![Add pipeline artifacts form](../images/t-hhd-ds-project-pipeline-artifacts-form.png)

    4.  Click **Create**.


## Verification

In the **Connections** tab for the project, check to see that your connections are listed.

![List of project connections](../images/t-hhd-ds-project-connections.png)

!!! important
    If your cluster uses self-signed certificates, your OpenShift AI administrator might need to provide a certificate authority \(CA\) to securely connect to the S3 object storage, as described in [Accessing S3-compatible object storage with self-signed certificates](https://docs.redhat.com/en/documentation/red_hat_openshift_ai_self-managed/latest/html/installing_and_uninstalling_openshift_ai_self-managed/working-with-certificates_certs#accessing-s3-compatible-object-storage-with-self-signed-certificates_certs) \(Self-Managed\).

## Next steps

If you want to complete the pipelines section of this tutorial, which includes part of the RAG section, go to [Enable AI pipelines](t-hhd-enabling-ai-pipelines.md).

Otherwise, skip to [Deploying and using a model](t-hhd-get-your-first-model-running.md).
