---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Compare runs in different experiments {#comparing-runs-in-different-experiments}

You can compare up to 10 pipeline runs from any experiment or pipeline in a project, including runs that do not have a corresponding pipeline, and view available parameter, scalar metric, confusion matrix, and receiver operating characteristic \(ROC\) curve data for all selected runs.

## Prerequisites

-   You have logged in to Red Hat OpenShift AI.
-   You have previously created a project that is available and has a pipeline server.
-   You have imported a pipeline to an active pipeline server.
-   You have created at least two pipeline runs.

## Procedure

1.  In the OpenShift AI dashboard, select **Develop &amp; train** → **Pipelines** → **Runs**.

    The **Runs** page opens.

2.  From the **Project** drop-down list, select the project that contains the runs that you want to compare.

3.  On the **Runs** tab, in the **Run** column, select the checkbox next to each run that you want to compare, and then click **Compare runs**. You can compare a maximum of 10 runs at one time.

    The **Compare runs** page opens and displays data for the runs that you selected.

    1.  The **Run list** section displays a list of selected runs. You can filter the list by run name, experiment, pipeline version, start date, and status.

    2.  The **Parameters** section displays parameter information for each selected run. Set the **Hide parameters with no differences** switch to **On** to hide parameters that have the same values.

    3.  The **Metrics** section displays scalar metric, confusion matrix, and ROC curve data for all selected runs.

        <div>

        1.  On the **Scalar metrics** tab, set the **Hide parameters with no differences** switch to **On** to hide parameters that have the same values.
        2.  On the **ROC curve** tab, in the artifacts list, adjust the ROC curve chart by clearing the checkbox next to artifacts that you want to remove from the chart.

        </div>
4.  To select different runs for comparison, click **Manage runs**.

    The **Manage runs** page opens.

    1.  From the filter drop-down list, select **Run**, **Experiment**, **Pipeline version**, **Created after**, or **Status** to filter the run list by each value.

    2.  Clear the checkbox next to each run that you want to remove from your comparison.

    3.  Select the checkbox next to each run that you want to add to your comparison.

5.  Click **Update**.


## Verification

-   The **Compare runs** page opens and displays data for the runs that you selected.
