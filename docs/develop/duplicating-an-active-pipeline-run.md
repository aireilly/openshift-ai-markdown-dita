---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Duplicate an active pipeline run {#duplicating-an-active-pipeline-run}

To make it easier to quickly execute pipeline runs with the same configuration in a pipeline experiment, you can duplicate them.

## Prerequisites

-   You have logged in to Red Hat OpenShift AI.
-   You have previously created a project that is available and contains a configured pipeline server.
-   You have imported a pipeline to an active pipeline server.
-   An active run is available to duplicate on the **Active** tab on the **Runs** page.

## Procedure

1.  From the OpenShift AI dashboard, click **Develop &amp; train** → **Experiments**.

2.  On the **Experiments** page, from the **Project** drop-down list, select the project that contains the pipeline experiment for the pipeline run that you want to duplicate.

3.  From the list of pipeline experiments, click the experiment that contains the pipeline run that you want to duplicate.

4.  Click the action menu \(**⋮**\) beside the relevant active run, and then click **Duplicate**.

5.  On the **Duplicate run** page, configure the duplicate run:

    1.  From the **Experiment** list, select a pipeline experiment to contain the duplicate run. Alternatively, to create a new pipeline experiment, click **Create new experiment**, and then complete the relevant fields in the **Create experiment** dialog.

    2.  In the **Name** field, enter a name for the duplicate run.

    3.  In the **Description** field, enter a description for the duplicate run.

    4.  From the **Pipeline** list, select a pipeline to contain the duplicate run. Alternatively, to create a new pipeline, click **Create new pipeline**, and then complete the relevant fields in the **Import pipeline** dialog.

    5.  From the **Pipeline version** list, select a pipeline version to contain the duplicate run. Alternatively, to upload a new version, click **Upload new version**, and then complete the relevant fields in the **Upload new version** dialog.

    6.  In the **Parameters** section, configure input parameters for the duplicate run by selecting parameters from the list.

    7.  Click **Create run**.

        The details page for the run opens.


## Verification

-   The duplicate pipeline run is displayed on the **Runs** tab on the **Runs** page for the pipeline experiment.
