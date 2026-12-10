---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# View pipeline step logs {#viewing-pipeline-step-logs}

To help you troubleshoot and audit your pipelines, you can review and analyze the log of each pipeline step using the log viewer. From here, you can search for specific log messages and download the logs for each step in your pipeline.

## Prerequisites

-   You have logged in to Red Hat OpenShift AI.
-   You have previously created a project that is available and contains a pipeline server.
-   You have imported a pipeline to an active pipeline server.
-   You have previously triggered a pipeline run.

## About this task

!!! note
    Logs are no longer stored in S3-compatible storage for Python scripts which are running in Elyra pipelines. From OpenShift AI version 2.11, you can view these logs in the pipeline step log viewer.

    For this change to take effect, you must use the Elyra runtime images provided in workbench images at version 2024.1 or later.

    If you have an older workbench image version, update the **Version selection** field to a compatible workbench image version, for example, `2024.1`, as described in [Updating a project workbench](updating-a-project-workbench.dita).

    Updating your workbench image version will clear any existing runtime image selections for your pipeline. After you update your workbench version, open your workbench IDE and update the properties of your pipeline to select a runtime image.

## Procedure

1.  From the OpenShift AI dashboard, click **Develop &amp; train** → **Pipelines** → **Runs**.

2.  On the **Runs** page, from the **Project** drop-down list, select the project that you want to view pipeline step logs for.

3.  On the **Runs** page, click the name of the run that you want to view logs for.

4.  On the run details page, on the **Graph** tab, click the pipeline step that you want to view logs for.

5.  Click the **Logs** tab.

6.  To view the logs of another pipeline step, from the **Steps** list, select the step that you want to view logs for.

7.  Analyze the log using the log viewer.

    -   To search for a specific log message, enter at least part of the message in the search bar.
    -   To view the full log in a separate browser window, click the action menu \(⋮\) and select **View raw logs**. Alternatively, to expand the size of the log viewer, click the action menu \(⋮\) and select **Expand**.

## Verification

-   You can view the logs for each step in your pipeline.
