---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Delete a scheduled pipeline run {#deleting-a-scheduled-pipeline-run}

To discard pipeline runs that you previously scheduled, but no longer require, you can delete them so that they do not appear on the **Schedules** page.

## Prerequisites

-   You have logged in to Red Hat OpenShift AI.
-   You have previously created a project that is available and contains a configured pipeline server.
-   You have imported a pipeline to an active pipeline server.
-   You have previously scheduled a run that is available to delete.

## Procedure

1.  From the OpenShift AI dashboard, click **Develop &amp; train** → **Experiments**.

2.  On the **Experiments** page, from the **Project** drop-down list, select the project that contains the pipeline experiment for the scheduled pipeline run that you want to delete.

3.  From the list of pipeline experiments, click the experiment that contains the scheduled pipeline run that you want to delete.

4.  On the **Runs** page, click the **Schedules** tab.

5.  Click the action menu \(**⋮**\) beside the scheduled pipeline run that you want to delete, and then click **Delete**.

6.  In the **Delete schedule** dialog, enter the run name in the text field to confirm that you intend to delete it.

7.  Click **Delete**.


## Verification

-   The run that you deleted is no longer displayed on the **Schedules** tab for the pipeline experiment.
