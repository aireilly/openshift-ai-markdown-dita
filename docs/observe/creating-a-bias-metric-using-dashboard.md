---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Create a bias metric by using the dashboard {#creating-a-bias-metric-using-dashboard}

You can use the OpenShift AI dashboard to create a bias metric for a model.

## Prerequisites

-   You are familiar with [the bias metrics that you can use with OpenShift AI](using-bias-metrics.md) and how to interpret them.
-   You are familiar with the specific data set schema and understand the names and meanings of the inputs and outputs.
-   Your OpenShift cluster administrator added you as a user to the OpenShift cluster and has installed the TrustyAI service for the project that contains the deployed models.
-   You set up TrustyAI for your project, as described in [Setting up TrustyAI for your project](setting-up-trustyai-for-your-project.md).

## Procedure

1.  Optional: To set the `TRUSTY_ROUTE` variable, follow these steps.

    1.  In a terminal window, log in to the OpenShift cluster where OpenShift AI is deployed.

        ```
        oc login
        ```

    2.  Set the `TRUSTY_ROUTE` variable to the external route for the TrustyAI service pod.

        ```
        TRUSTY_ROUTE=https://$(oc get route/trustyai-service --template={{.spec.host}})
        ```

2.  In the left menu of the OpenShift AI dashboard, click **AI hub** → **Deployments**.

3.  On the **Deployments** page, select your project from the drop-down list.

4.  Click the name of the model that you want to configure bias metrics for.

5.  On the metrics page for the model, click the **Model bias** tab.

6.  Click **Configure**.

7.  In the **Configure bias metrics** dialog, complete the following steps to configure bias metrics:

    1.  In the **Metric name** field, type a unique name for your bias metric. Note that you cannot change the name of this metric later.

    2.  From the **Metric type** list, select one of the metrics types that are available in OpenShift AI.

    3.  In the **Protected attribute** field, type the name of an attribute in your model that you want to monitor for bias.

        !!! tip
            You can use a `curl` command to query the metadata endpoint and view input attribute names and values. For example: `curl -H "Authorization: Bearer $TOKEN" $TRUSTY_ROUTE/info | jq ".[0].data.inputSchema"`

    4.  In the **Privileged value** field, type the name of a privileged group for the protected attribute that you specified.

    5.  In the **Unprivileged value** field, type the name of an unprivileged group for the protected attribute that you specified.

    6.  In the **Output** field, type the name of the model outcome that you want to monitor for bias.

        !!! tip
            You can use a `curl` command to query the metadata endpoint and view output attribute names and values. For example: `curl -H "Authorization: Bearer $TOKEN" $TRUSTY_ROUTE/info | jq ".[0].data.outputSchema"`

    7.  In the **Output value** field, type the value of the outcome that you want to monitor for bias.

    8.  In the **Violation threshold** field, type the bias threshold for your selected metric type. This threshold value defines how far the specified metric can be from the fairness value for your metric, before the model is considered biased.

    9.  In the **Metric batch size** field, type the number of model inferences that OpenShift AI includes each time it calculates the metric.

8.  Ensure that the values you entered are correct.

    !!! note
        You cannot edit a model bias metric configuration after you create it. Instead, you can duplicate a metric and then edit \(configure\) it; however, the history of the original metric is not applied to the copy.

9.  Click **Configure**.


## Verification

-   The **Bias metric configuration** page shows the bias metrics that you configured for your model.

## Next steps

To view metrics, on the **Bias metric configuration** page, click **View metrics** in the upper-right corner.
