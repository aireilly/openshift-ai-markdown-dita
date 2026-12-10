---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Deploy models with Models-as-a-Service {#deploy-models-using-dashboard-wizard}

In Red Hat OpenShift AI, you can deploy generative AI models through the dashboard wizard and publish them to Models-as-a-Service \(MaaS\) so that administrators can enforce subscription-based quota and token limits.

## Prerequisites

-   You are logged in to the OpenShift AI dashboard.
-   You have administrator access to a project in OpenShift AI.
-   Your cluster administrator has installed the required Operators and infrastructure for Models-as-a-Service. For more information, see [Platform and Operator prerequisites for Models-as-a-Service](maas-prerequisites.md).
-   If you plan to use distributed inference with llm-d, your cluster administrator has enabled distributed inference, including authentication for LLM Inference Service.
-   If you plan to use vLLM runtime with Models-as-a-Service, your cluster administrator has enabled the vLLM deployment on MaaS feature flag: `spec.dashboardConfig.vLLMDeploymentOnMaaS: true` in the `OdhDashboardConfig` custom resource. vLLM runtime support for Models-as-a-Service is a Technology Preview feature.

## Procedure

1.  In the left navigation menu, click **Projects**.

2.  Click the name of the project where you want to deploy the model.

3.  Click the **Deployments** tab.

4.  Click **Deploy model** to open the wizard.

5.  In the **Model details** section, specify your storage connection and model path.

6.  Complete the model configuration based on whether `vLLMDeploymentOnMaaS` is enabled in the `OdhDashboardConfig` custom resource:

    If `vLLMDeploymentOnMaaS` is enabled
    :   1.  In the **Model details** section, select **Generative AI model \(Example, LLM\)** as the model type.
2.  Make sure that the **Use legacy deployment method** checkbox is unchecked.
3.  Click **Next**.
4.  In the **Model deployment** section, enter a unique model deployment name using lowercase letters, numbers, and hyphens.
5.  Select an appropriate hardware profile for your model.
6.  Select one of the following deployment resources:
    -   **Distributed inference with llm-d** for distributed inference support.
    -   A vLLM-based `LLMInferenceServiceConfig`, such as **vLLM NVIDIA CUDA GPU LLMInferenceServiceConfig**, for vLLM-based serving as a Technology Preview feature in Red Hat OpenShift AI.
    If `vLLMDeploymentOnMaaS` is not enabled
    :   1.  In the **Model details** section, select **Generative AI model \(Example, LLM\)** as the model type.
2.  Click **Next**.
3.  In the **Model deployment** section, enter a unique model deployment name using lowercase letters, numbers, and hyphens.
4.  Select an appropriate hardware profile for your model.
5.  Select **Distributed inference with llm-d** as the deployment resource.
    !!! note
        Models deployed for MaaS use the `LLMInferenceService` architecture, which is designed for large language models and integrates with the MaaS gateway for subscription-based quota enforcement. The legacy deployment method uses traditional KServe `InferenceService` resources with serving runtimes.

7.  In the **Model deployment** section, in the **Number of replicas** field, enter the number of replicas to deploy. The default is 1. For production workloads, consider deploying at least 2 replicas for high availability.

8.  Click **Next**.

9.  In the **Advanced settings** section, configure MaaS publishing:

    1.  Under **Model availability**, select **Publish as MaaS** to make the model accessible to users through the MaaS gateway.

        !!! note
            Publishing as MaaS creates a `MaaSModelRef` object that registers the model with MaaS for subscription assignment. After publishing, an administrator must create a subscription and add this model to make it accessible to user groups.

    2.  Optional: Select **Add custom runtime arguments** or **Add custom runtime environment variables** to customize model behavior.

    3.  Click **Next**.

10. In the **Review** section, verify your configuration settings:

    1.  Review the model details, deployment configuration, and advanced settings.

    2.  Click **Deploy model**.


## Verification

-   Verify that the model appears on the **Deployments** tab with a checkmark in the **Status** column.
-   Verify that the model was published to MaaS:

    ```terminal
    $ oc get maasmodelref -n <your-project-namespace>
    ```

    You should see a `MaaSModelRef` object for your deployed model.


!!! note
    Models published to MaaS require subscription and authorization policy configuration before users can access them.

## Additional resources

-   [Create a subscription for Models-as-a-Service](create-maas-subscription.md)
-   [Create an authorization policy](create-maas-authorization-policy.md)
-   [Troubleshoot MaaS administration](maas-administration-troubleshooting.md)
