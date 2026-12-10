---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Download a pipeline version {#downloading-a-pipeline-version}

To make further changes to an AI pipeline version that you previously uploaded to OpenShift AI, you can download pipeline version code from the user interface.

## Prerequisites

-   You have logged in to Red Hat OpenShift AI.
-   You have previously created a project that is available and contains a configured pipeline server.
-   You have created and imported a pipeline to an active pipeline server that is available to download.

## Procedure

1.  From the OpenShift AI dashboard, click **Develop &amp; train** → **Pipelines** → **Pipeline definitions**.

2.  On the **Pipeline definitions** page, from the **Project** drop-down list, select the project that contains the version that you want to download.

3.  Click **Expand** \(![rhoai expand icon](../images/rhoai-expand-icon.png)\) beside the pipeline that contains the version that you want to download.

4.  Click the pipeline version that you want to download.

    The pipeline version details page opens.

5.  Click the **Pipeline spec** tab, and then click the **Download** button \(![rhoai download icon](../images/rhoai-download-icon.png)\) to download the YAML file that contains the pipeline version code to your local machine.


## Verification

-   The pipeline version code downloads to your browser’s default directory for downloaded files.
