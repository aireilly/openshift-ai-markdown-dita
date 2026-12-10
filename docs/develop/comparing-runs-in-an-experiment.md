---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Compare runs in an experiment {#comparing-runs-in-an-experiment}

You can compare up to 10 pipeline runs in the same experiment at one time, and view available parameter, scalar metric, confusion matrix, and receiver operating characteristic \(ROC\) curve data for all selected runs.

## Prerequisites

-   You have logged in to Red Hat OpenShift AI.
-   You have previously created a project that is available and has a pipeline server.
-   You have imported a pipeline to an active pipeline server.
-   You have created at least two pipeline runs.

## About this task

To compare runs from different experiments or pipelines, or to view every pipeline run in a project, see [Compare runs in different experiments](comparing-runs-in-different-experiments.md).

## Procedure

1.  In the OpenShift AI dashboard, select **Develop &amp; train** → **Experiments**.

    The **Experiments** page opens.

2.  From the **Project** drop-down list, select the project that contains the runs that you want to compare.

3.  On the **Experiments** tab, in the **Experiment** column, click the experiment that you want to compare runs for. To select runs that are not in an experiment, click **Default**. All runs that are created without specifying an experiment will appear in the **Default** group.

    The **Runs** page opens.

4.  Select the checkbox next to each run that you want to compare, and then click **Compare runs**. You can compare a maximum of 10 runs at one time.

    The **Compare runs** page opens and displays data for the runs that you selected.

    1.  The **Run list** section displays a list of selected runs. You can filter the list by run name, pipeline version, start date, and status.

    2.  The **Parameters** section displays parameter information for each selected run. Set the **Hide parameters with no differences** switch to **On** to hide parameters that have the same values.

    3.  The **Metrics** section displays scalar metric, confusion matrix, and ROC curve data for all selected runs.

        <div>

        1.  On the **Scalar metrics** tab, set the **Hide parameters with no differences** switch to **On** to hide parameters that have the same values.
        2.  On the **ROC curve** tab, in the artifacts list, adjust the ROC curve chart by clearing the checkbox next to artifacts that you want to remove from the chart.

        </div>
5.  To select different runs for comparison, click **Manage runs**.

    The **Manage runs** dialog opens.

    1.  From the filter drop-down list, select **Run**, **Pipeline version**, **Created after**, or **Status** to filter the run list by each value.

    2.  Clear the checkbox next to each run that you want to remove from your comparison.

    3.  Select the checkbox next to each run that you want to add to your comparison.

6.  Click **Update**.


## Verification

-   The **Compare runs** page opens and displays data for the runs that you selected.
