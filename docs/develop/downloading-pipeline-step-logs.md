---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Download pipeline step logs {#downloading-pipeline-step-logs}

Instead of viewing the step logs of a pipeline run using the log viewer on the OpenShift AI dashboard, you can download them for further analysis.

## Prerequisites

-   You have logged in to Red Hat OpenShift AI.
-   You have previously created a project that is available and contains a pipeline server.
-   You have imported a pipeline to an active pipeline server.
-   You have previously triggered a pipeline run.

## Procedure

1.  From the OpenShift AI dashboard, click **Develop &amp; train** → **Pipelines** → **Runs**.

2.  On the **Runs** page, from the **Project** drop-down list, select the project that you want to download logs for.

3.  On the **Runs** page, click the name of the run that you want to download logs for.

4.  On the run details page, on the **Graph** tab, click the pipeline step that you want to download logs for.

5.  Click the **Logs** tab.

6.  In the log viewer, click the **Download** button \(![rhoai download icon](../images/rhoai-download-icon.png)\).

    1.  Select **Download current stop log** to download the log for the current pipeline step.

    2.  Select **Download all step logs** to download the logs for all steps in your pipeline run.


## Verification

-   The step logs download to your browser’s default directory for downloaded files.
