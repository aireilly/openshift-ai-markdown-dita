---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Import a pipeline to the dashboard {#importing-a-pipeline}

To help you begin working with AI pipelines in OpenShift AI, you can import a YAML file containing your pipeline’s code to an active pipeline server, or you can import the YAML file from a URL. This file contains a Kubeflow pipeline compiled by using the Kubeflow compiler.

## Prerequisites

-   You have logged in to Red Hat OpenShift AI.
-   You have previously created a project that is available and contains a configured pipeline server.
-   You have compiled your pipeline with the Kubeflow compiler and you have access to the resulting YAML file.
-   If you are uploading your pipeline from a URL, the URL is publicly accessible.

!!! note
    If your pipeline is defined in Python code instead of a YAML file, compile it first by using the KFP SDK. For more information, see *Compiling the pipeline YAML with the Kubeflow Pipelines SDK*.

## Procedure

1.  From the OpenShift AI dashboard, click **Develop &amp; train** → **Pipelines** → **Pipeline definitions**.

2.  On the **Pipeline definition** page, from the **Project** drop-down list, select the project that you want to import a pipeline to.

3.  Click **Import pipeline**.

4.  In the **Import pipeline** dialog, enter the details for the pipeline that you want to import.

    1.  In the **Pipeline name** field, enter a name for the pipeline that you want to import.

    2.  In the **Pipeline description** field, enter a description for the pipeline that want to import.

    3.  Select where you want to import your pipeline from by performing one of the following actions:

        <div>

        -   Select **Upload a file** to upload your pipeline from your local machine’s file system. Import your pipeline by clicking **Upload**, or by dragging and dropping a file.
        -   Select **Import by url** to upload your pipeline from a URL, and then enter the URL into the text box.

        </div>
    4.  Click **Import pipeline**.


## Verification

-   The pipeline that you imported is displayed on the **Pipeline definitions** page and on the **Pipelines** tab on the project details page.
