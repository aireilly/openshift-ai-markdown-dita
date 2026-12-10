---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Restore an archived pipeline run {#restoring-an-archived-pipeline-run}

You can restore an archived run to the active state.

## Prerequisites

-   You have logged in to Red Hat OpenShift AI.
-   You have previously created a project that is available and has a pipeline server.
-   You have imported a pipeline to an active pipeline server.
-   An archived run exists in your project.

## Procedure

1.  From the OpenShift AI dashboard, click **Develop &amp; train** → **Experiments**.

2.  On the **Experiments** page, from the **Project** drop-down list, select the project that contains the pipeline experiment that you want to restore.

3.  From the list of pipeline experiments, click the experiment that contains the archived pipeline run that you want to restore.

4.  On the **Runs** page, click the **Archive** tab.

5.  Click the action menu \(**⋮**\) beside the pipeline run that you want to restore, and then click **Restore**.

6.  In the **Restore run?** dialog, click **Restore**.


## Verification

-   The restored run is displayed on the **Runs** tab on the **Runs** page for the pipeline experiment.
