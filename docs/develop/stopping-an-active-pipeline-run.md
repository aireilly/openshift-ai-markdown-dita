---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Stop an active pipeline run {#stopping-an-active-pipeline-run}

If you no longer require an active pipeline run to continue executing in a pipeline experiment, you can stop the run before its defined end date.

## Prerequisites

-   You have logged in to Red Hat OpenShift AI.
-   There is a previously created project available that contains a pipeline server.
-   You have imported a pipeline to an active pipeline server.
-   An active pipeline run is currently executing.

## Procedure

1.  From the OpenShift AI dashboard, click **Develop &amp; train** → **Experiments**.

2.  On the **Experiments** page, from the **Project** drop-down list, select the project that contains the pipeline experiment for the active run that you want to stop.

3.  From the list of pipeline experiments, click the pipeline experiment that contains the run that you want to stop.

4.  On the **Runs** tab, click the action menu \(**⋮**\) beside the active run that you want to stop, and then click **Stop**.

    There might be a short delay while the run stops.


## Verification

-   The `Failed` status icon \(![The pipeline run failure icon](../images/pipeline-run-fail.png)\) is displayed in the **Status** column of the stopped run.
