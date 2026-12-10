---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# View pipeline artifacts {#viewing-pipeline-artifacts}

After a pipeline run executes, you can view its artifacts from the OpenShift AI dashboard to evaluate run performance and understand your pipeline components.

## Prerequisites

-   You have logged in to Red Hat OpenShift AI.
-   You have previously created a project that is available and contains a pipeline server.
-   You have imported a pipeline to an active pipeline server.
-   You have previously triggered a pipeline run.

## Procedure

1.  From the OpenShift AI dashboard, click **Develop &amp; train** → **Pipelines** → **Artifacts**.

2.  On the **Artifacts** page, from the **Project** drop-down list, select the project that contains the pipeline experiment for the pipeline artifacts that you want to view.

3.  Click an artifact name in the list to view additional information about the artifact, including its original run, original execution, and properties.

4.  To view or download the content of an artifact stored in S3-compatible object storage, click the preview icon, the download icon, or the active artifact URI link.

    Clicking the preview icon or the URI link for content that your browser can display \(such as plain text, HTML, or markdown\) opens the artifact in a new browser tab. Clicking the download icon or the URI link for content that your browser cannot display \(such as a model file\) downloads the artifact. To download an artifact that is displayed in a browser tab, right-click the content and then click **Save as**.


## Verification

-   On the **Artifacts** page, you can view the details of each pipeline artifact, such as its name, unique ID, type, and URI.
