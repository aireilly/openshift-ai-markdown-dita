---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Customize the parameters of a deployed model-serving runtime {#customizing-parameters-serving-runtime}

You might need additional parameters beyond the default ones to deploy specific models or to enhance an existing model deployment. In such cases, you can modify the parameters of an existing runtime to suit your deployment needs.

## Prerequisites

-   You have logged in to OpenShift AI as a user with OpenShift AI administrator privileges.
-   You have deployed a model.

## About this task

!!! note
    Customizing the parameters of a runtime only affects the selected model deployment.

## Procedure

1.  From the OpenShift AI dashboard, click **AI hub** → **Deployments**.

    The **Deployments** page opens.

2.  Click **Stop** next to the name of the model you want to customize.

3.  Click the action menu \(⋮\) and select **Edit**.

    The **Configuration parameters** section shows predefined serving runtime parameters, if any are available.

4.  Customize the runtime parameters in the **Configuration parameters** section:

    1.  Modify the values in **Additional serving runtime arguments** to define how the deployed model behaves.

    2.  Modify the values in **Additional environment variables** to define variables in the model’s environment.

        !!! note
            Do not modify the port or model serving runtime arguments, because they require specific values to be set. Overwriting these parameters can cause the deployment to fail.

        !!! note
            Set `VLLM_CPU_KVCACHE_SPACE` to define the KV cache size for vLLM. For example, `VLLM_CPU_KVCACHE_SPACE=40` allocates 40 GiB of memory to the KV cache. Increase this value to enable vLLM to handle more parallel requests. Choose a value that matches your hardware capacity and memory management requirements. The default is 0. When set to 0, vLLM does not reserve dedicated KV cache memory and instead allocates from available system memory at runtime, which can result in out-of-memory errors.

5.  After you are done customizing the runtime parameters, click **Redeploy** to save.

6.  Click **Start** to deploy the model with your changes.


## Verification

-   Confirm that the deployed model is shown on the **Deployments** tab for the project, and on the **Deployments** page of the dashboard with a checkmark in the **Status** column.
-   Confirm that the arguments and variables that you set appear in `spec.predictor.model.args` and `spec.predictor.model.env` by one of the following methods:
    -   Checking the InferenceService YAML from the OpenShift Console.
    -   Using the following command in the OpenShift CLI:

        ```
        oc get -o json inferenceservice <inferenceservicename/modelname> -n <projectname>
        ```
