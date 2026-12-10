---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Set up tracing with MLflow {#t-hhd-tracing-with-mlflow}

With MLflow tracing, you can collect inputs and responses to the model, as well as any intermediate steps added. This provides a history of user interactions and model responses, which you can use to test and improve your AI systems.

## Prerequisites

-   You have deployed a model as described in [Deploy a model from the model catalog](t-hhd-deploying-a-model-from-the-catalog.dita).
-   You have set up a workbench as described in [Create a workbench](t-hhd-creating-a-workbench.md).

## About this task

You send requests to the model with tracing enabled, then view the collected traces in the MLflow UI.

## Procedure

1.  Return to the workbench and open the notebook called [`1_mlflow_request.ipynb`](https://github.com/rh-aiservices-bu/hospital-helpdesk/blob/main/1_mlflow_request.ipynb).

    This notebook shows how to set up a connection with MLflow and enable tracing to collect information from the requests that the notebook sends.

    !!! note
        You need to enable tracing in all applications you want to appear in the trace. In this case, you enable it from within your Python code.

2.  Complete the notebook. Then, continue this tutorial.


## Verification

1.  After the notebook has finished running, return to the OpenShift AI dashboard and select **Observe &amp; Monitor** &gt; **Agent observability**.
2.  Verify that you are in the correct project, and then click the **hospital-helpdesk** experiment.

    ![Click the experiment](../images/t-hhd-click-experiment.png)

3.  An overview of your MLflow-tracked requests in this experiment appears. To see the specific traces, select the **Traces** section.

    ![Experiment overview](../images/t-hhd-experiment-overview.png)

4.  Your traces from the requests you made in the notebook are listed. There are five in total. Click the top trace to see more details.

    ![Traces](../images/t-hhd-traces.png)

5.  A trace provides information such as the system prompt, the input, the output, and any metadata.

    Click around a bit to see what you can see inside this trace.

    ![Trace info](../images/t-hhd-trace-info.png)

6.  Optionally, click **Assess** to add **Feedback** and **Expectations** to the trace.

    You can then add this trace to a dataset by clicking the little dataset icon and use the dataset to evaluate other models or system prompts to see whether they behave according to your **Expectations**. This provides a way to build an evaluation dataset from your traces.

    ![Show Assessment](../images/t-hhd-show-assessment.png)


## Next steps

Next, implement some more advanced workflows, starting with [RAG](t-hhd-rag.md)
