---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Send inference data to your deployed model {#sending-training-data-to-trustyai}

To use TrustyAI for bias monitoring or data drift detection, you must send training data for your model to TrustyAI.

## Prerequisites

-   Your OpenShift cluster administrator added you as a user to the OpenShift cluster and has installed the TrustyAI service for the project that contains the deployed models.
-   You authenticated the TrustyAI service as described in [Authenticating the TrustyAI service](authenticating-trustyai-service.md).
-   You have uploaded model training data to TrustyAI.
-   Your deployed model is registered with TrustyAI.

## Procedure

1.  Verify that the TrustyAI service has registered your deployed model:

    1.  In the OpenShift console, go to **Workloads** → **Pods**.

    2.  From the project list, select the project that contains your deployed model.

    3.  Inspect the `InferenceService` for your deployed model. For example, run the following command:

        ```bash
         oc describe inferenceservice my-model -n my-namespace
        ```

    4.  When inspecting the `InferenceService`, you should see the following field in the specification:

        ```bash
        Logger:
              # ...
              Mode:  all
              URL:   https://trustyai-service.my-namespace.svc.cluster.local
        ```

2.  Set the `TRUSTY_ROUTE` variable to the external route for the TrustyAI service pod:

    ```
    TRUSTY_ROUTE=https://$(oc get route/trustyai-service --template={{.spec.host}})
    ```

3.  Get the inference endpoints for the deployed model, as described in [Accessing the inference endpoint for a deployed model](../deploy/accessing-inference-endpoint-for-model.md).

4.  Send data to this endpoint. For more information, see the [KServe v2 Inference Protocol documentation](https://kserve.github.io/archive/0.8/modelserving/inference_api/#server-metadata-response-json-object).


## Verification

Follow these steps to view cluster metrics and verify that TrustyAI is receiving data.

1.  Log in to the OpenShift web console.
2.  Switch to the **Developer** perspective.
3.  In the left menu, click **Observe**.
4.  On the **Metrics** page, click the **Select query** list and then select **Custom query**.
5.  In the **Expression** field, enter `trustyai_model_observations_total` and press Enter. Your model should be listed and reporting observed inferences.
6.  Optional: Select a time range from the list above the graph. For example, select **5m**.
