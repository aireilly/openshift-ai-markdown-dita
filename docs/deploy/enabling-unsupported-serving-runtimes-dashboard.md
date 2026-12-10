---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Enable limited-support serving runtimes from the Dashboard {#enabling-unsupported-serving-runtimes-dashboard}

As an administrator, you can enable Red Hat-built limited-support vLLM fast-build runtimes, where available in your version of OpenShift AI, through the Dashboard by accepting a risk acknowledgment modal.

## Prerequisites

-   You have logged in to OpenShift AI with administrator privileges.
-   You have access to **Settings** → **Model resources and operations** → **Serving runtimes** in the OpenShift AI Dashboard.
-   You understand the 1-month support coverage window for limited-support runtimes.
-   If you plan to enable limited-support vLLM accelerator configurations \(LLMInferenceServiceConfigs\), your cluster administrator has enabled the vLLM deployment on MaaS feature flag: `spec.dashboardConfig.vLLMDeploymentOnMaaS: true` in the `OdhDashboardConfig` custom resource. This feature is available as a Technology Preview.

## About this task

Limited-support vLLM runtimes and accelerator configurations are hidden from data scientists until you explicitly accept the risk and enable them. The Dashboard workflow guides you through understanding the 1-month support window and accepting responsibility for runtime updates.

## Procedure

1.  In the OpenShift AI Dashboard, click **Settings** → **Model resources and operations** and choose one of the following:

    -   **Serving runtimes** - To enable limited-support ServingRuntime templates
    -   **LLM accelerator configurations** - To enable limited-support LLMInferenceServiceConfig accelerator configurations \(requires the `vLLMDeploymentOnMaaS` feature flag enabled\)

        The selected page opens and shows the available runtimes or configurations.

2.  Scroll to identify vLLM runtimes marked with the **Limited support** badge and **fast-N** version badge.

    For example, "vLLM ServingRuntime for KServe" with badges "Limited support", "0.6.1", and "fast-1".

3.  Locate the toggle switch for the limited-support runtime you want to enable.

4.  Click the toggle switch to enable the runtime or configuration.

    A modal is displayed with text specific to the resource type:

    -   For serving runtimes: **Enable limited-support runtime?** with the message "The support coverage for this runtime is limited to 1 month after release."
    -   For accelerator configurations: **Enable limited-support accelerator configuration?** with the message "The support coverage for this accelerator configuration is limited to 1 month after release."
5.  Select the **I understand** checkbox.

6.  Click **Enable**.

    The modal closes. The runtime now is displayed as enabled on the **Serving runtimes** page with the **Limited support** badge.

7.  Optional: If you manage runtimes or configurations via GitOps, verify that the acceptance annotation was set:

    ```terminal
    # For serving runtimes:
    $ oc get template <runtime-name> -o yaml | grep unsupported-status-accepted
    
    # For accelerator configurations:
    $ oc get llminferenceserviceconfig <config-name> -o yaml | grep unsupported-status-accepted
    ```

    **Example output**

    ```yaml
    opendatahub.io/unsupported-status-accepted: "true"
    ```


## Verification

-   The limited-support vLLM runtime is displayed in an enabled state on the **Serving runtimes** page with the **Limited support** badge.
-   Data scientists can now see the runtime in the model deployment wizard runtime selection dropdown.
-   The runtime displays three badges: "Limited support", version, and "fast-N".

## Additional resources

-   [Understanding vLLM runtime support levels](understanding-vllm-support-levels.md)
-   [Enabling limited-support serving runtimes via GitOps](enabling-unsupported-serving-runtimes-gitops.md)
-   [Limited-support runtime state and backward compatibility](unsupported-runtime-state.md)
