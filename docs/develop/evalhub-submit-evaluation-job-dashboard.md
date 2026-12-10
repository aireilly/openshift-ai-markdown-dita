---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Run a single benchmark evaluation {#evalhub-submit-evaluation-job-dashboard}

Submit evaluation jobs for your models directly from the OpenShift AI dashboard when you don't want to use an entire collection. You can configure evaluation parameters, set benchmarks, and optionally set pass or fail thresholds to validate model performance against expected criteria.

## Prerequisites

-   You have logged in to Red Hat OpenShift AI.
-   You have a deployed model with an inference endpoint.
-   The Evaluations page is enabled in the OpenShift AI dashboard. If it is not visible, set `disableEvalHub` to false in the `OdhDashboardConfig` custom resource \(CR\).

## About this task

EvalHub logs evaluation results to MLflow for tracking and comparison.

## Procedure

1.  In the OpenShift AI dashboard, click **Develop &amp; train** → **Evaluations**.

2.  Click**Benchmark collections**.

3.  Click **Explore** in the **Browse all benchmarks**section.

4.  Click **Select benchmark** on the benchmark you want to run.

5.  Configure the basic evaluation parameters:

    -   **Evaluation name**: Enter a unique name for the evaluation job. By default, the name is the evaluation timestamp. This name identifies the job in the evaluations list and in MLflow experiments.
    -   **MLflow experiment**: Select an existing MLflow experiment from the dropdown menu. Evaluation results are logged as runs within the selected experiment.
    -   **Source**: Select the source to evaluate from the dropdown menu. You can choose a model, an agent, or pre-recorded responses as a source.
    -   Enter additional parameters, such as the source name, **Endpoint URL**, or **Dataset URL**, depending on the selected source.
6.  Optional: Change the evaluation threshold values by dragging the slider to select a value between `0` and `100`. This value is equivalent to the `0.0`-`1.0` threshold used in the API.

    Alternatively, click the numeric input field to the right of the slider and type a value.

    Thresholds define pass or fail criteria for evaluation results. If you set a threshold, the evaluation results include a pass or fail status based on whether the overall score meets the specified value.

7.  Click **Benchmark parameters** to expand the section and configure benchmark-specific parameters. For example, if you evaluate with the **Basic science Q&amp;A** benchmark, add the following parameters:

    ```
      {
        "num_examples": 10,
        "limit": 5,
        "tokenizer": "google/flan-t5-small"
      }
    ```

8.  Click **Evaluate**.

    The evaluation job is submitted and the page returns to the evaluations list.


## Verification

1.  On the **Evaluations** page, locate your evaluation job in the list.
2.  Verify that the **Status** column shows **Running** while the job executes. The job progresses to **Completed** when all benchmarks finish successfully, or **Failed** if an error occurs.
3.  When the job completes, click the evaluation name to view detailed results, including benchmark scores and pass or fail status if you configured a threshold.

## Additional resources

-   [Dashboard configuration options](../configure/ref-dashboard-configuration-options.md)
