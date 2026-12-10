---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Execute a pipeline run {#executing-a-pipeline-run}

By default, a pipeline run executes once immediately after it is created.

## Prerequisites

-   You have logged in to Red Hat OpenShift AI.
-   You have previously created a project that is available and contains a configured pipeline server.
-   You have imported a pipeline to an active pipeline server.

## Procedure

1.  From the OpenShift AI dashboard, click **Develop &amp; train** → **Experiments**.

2.  On the **Experiments** page, from the **Project** drop-down list, select the project that contains the pipeline experiment that you want to create a run for.

3.  From the list of pipeline experiments, click the experiment that you want to create a run for.

4.  Click **Create run**.

5.  On the **Create run** page, configure the run:

    1.  From the **Experiment** list, select the pipeline experiment that you want to create a run for. Alternatively, to create a new pipeline experiment, click **Create new experiment**, and then complete the relevant fields in the **Create experiment** dialog.

    2.  In the **Name** field, enter a name for the run, up to 255 characters.

    3.  In the **Description** field, enter a description for the run, up to 255 characters.

    4.  From the **Pipeline** list, select the pipeline that you want to create a run for. Alternatively, to create a new pipeline, click **Create new pipeline**, and then complete the relevant fields in the **Import pipeline** dialog.

    5.  From the **Pipeline version** list, select the pipeline version to create a run for. Alternatively, to upload a new version, click **Upload new version**, and then complete the relevant fields in the **Upload new version** dialog.

    6.  Configure the input parameters for the run by selecting the parameters from the list.

    7.  Click **Create run**.

        The details page for the run opens.


## Verification

-   The pipeline run that you created is displayed on the **Runs** tab on the **Runs** page for the pipeline experiment.
