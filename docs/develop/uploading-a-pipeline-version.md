---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Upload a pipeline version {#uploading-a-pipeline-version}

You can upload a YAML file to an active pipeline server that contains the latest version of your pipeline, or you can upload the YAML file from a URL. The YAML file must consist of a Kubeflow pipeline compiled by using the Kubeflow compiler.

## Prerequisites

-   You have logged in to Red Hat OpenShift AI.
-   You have previously created a project that is available and contains a configured pipeline server.
-   You have a pipeline version available and ready to upload.
-   If you are uploading your pipeline version from a URL, the URL is publicly accessible.
-   If your pipeline version is based on Python code, compile it to YAML before uploading. For more information, see *Compiling the pipeline YAML with the Kubeflow Pipelines SDK*.

## Procedure

1.  From the OpenShift AI dashboard, click **Develop &amp; train** → **Pipelines** → **Pipeline definitions**.

2.  On the **Pipeline definitions** page, from the **Project** drop-down list, select the project that you want to upload a pipeline version to.

3.  Click the **Import pipeline** drop-down list, and then select **Upload new version**.

4.  In the **Upload new version** dialog, enter the details for the pipeline version that you are uploading.

    1.  From the **Pipeline** list, select the pipeline that you want to upload your pipeline version to.

    2.  In the **Pipeline version name** field, confirm the name for the pipeline version, and change it if necessary.

    3.  In the **Pipeline version description** field, enter a description for the pipeline version.

    4.  Select where you want to upload your pipeline version from by performing one of the following actions:

        <div>

        -   Select **Upload a file** to upload your pipeline version from your local machine’s file system. Import your pipeline version by clicking **Upload**, or by dragging and dropping a file.
        -   Select **Import by url** to upload your pipeline version from a URL, and then enter the URL into the text box.

        </div>
    5.  Click **Upload**.


## Verification

-   The pipeline version that you uploaded is displayed on the **Pipeline definitions** page. Click **Expand** \(![rhoai expand icon](../images/rhoai-expand-icon.png)\) on the row containing the pipeline to view its versions.
-   The **Version** column on the row containing the pipeline version that you uploaded on the **Pipeline definitions** page increments by one.
