---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Enable limited-support serving runtimes using GitOps {#enabling-unsupported-serving-runtimes-gitops}

You can enable Red Hat-built limited-support vLLM runtimes and accelerator configurations, where available in your version of OpenShift AI, declaratively by adding acceptance annotations to `ServingRuntime` or `LLMInferenceServiceConfig` YAML manifests in your GitOps pipeline. This approach does not require Dashboard interaction while maintaining auditable acceptance records in Git history.

## Prerequisites

-   You have a GitOps pipeline \(for example, ArgoCD, Flux\) configured with cluster-admin RBAC permissions.
-   You have access to the `ServingRuntime` or `LLMInferenceServiceConfig` YAML templates for the fast-build vLLM runtime you want to enable.
-   You understand the 1-month support coverage window for limited-support runtimes.
-   You have documented your acceptance decision in your change management process.

## Procedure

1.  Obtain the `ServingRuntime` or `LLMInferenceServiceConfig` YAML template for the limited-support vLLM runtime.

2.  Add the required annotations to the `metadata.annotations` section. For example, a fast-1 vLLM runtime template:

    **ServingRuntime fast-1 vLLM runtime template example**

    ```yaml
    apiVersion: serving.kserve.io/v1alpha1
    kind: ServingRuntime
    metadata:
      name: vllm-runtime-fast-1
      annotations:
        opendatahub.io/support-status: unsupported
        opendatahub.io/unsupported-status-accepted: "true"
        opendatahub.io/fast-version: "1"
        opendatahub.io/recommended-accelerators: '["nvidia.com/gpu"]'
        openshift.io/display-name: vLLM ServingRuntime for KServe (fast-1)
    spec:
      # ... (runtime specification)
    ```

    Where:

    -   `opendatahub.io/support-status`: Marks the runtime as limited-support, requiring acceptance.
    -   `opendatahub.io/unsupported-status-accepted`: Indicates administrator acceptance of the 1-month support window.
    -   `opendatahub.io/fast-version`: Fast build version number. The Dashboard displays this with a "fast-" prefix \(for example, a value of "1" displays as "fast-1"\).

        **LLMInferenceServiceConfig example**

        ```yaml
        apiVersion: serving.kserve.io/v1alpha1
        kind: LLMInferenceServiceConfig
        metadata:
          name: vllm-config-fast-1
          annotations:
            opendatahub.io/support-status: unsupported
            opendatahub.io/unsupported-status-accepted: "true"
            opendatahub.io/fast-version: "1"
        spec:
          # ... (configuration specification)
        ```

    -   `opendatahub.io/support-status`: Marks the configuration as limited-support.
    -   `opendatahub.io/unsupported-status-accepted`: Indicates administrator acceptance via GitOps.
    -   `opendatahub.io/fast-version`: Fast build version number. The Dashboard displays this with a "fast-" prefix \(for example, a value of "1" displays as "fast-1"\).
3.  Commit the YAML manifest to your GitOps repository with a descriptive commit message documenting your acceptance decision:

    ```terminal
    $ git add runtimes/vllm-runtime-fast-1.yaml
    $ git commit -m "Enable vLLM fast-1 runtime for experimentation workloads
    
    Accepted limited-support status with 1-month support window.
    Migration to fast-2 or GA runtime planned before support expiration.
    Risk accepted by: Admin Name <admin@example.com>
    JIRA: RHOAI-1234"
    ```

4.  Push the commit to trigger your GitOps sync:

    ```terminal
    $ git push origin main
    ```

5.  Wait for your GitOps tool to sync the changes to the cluster.

6.  Verify that the runtime or configuration is displayed in the OpenShift AI Dashboard:

    1.  Go to **Settings** → **Model resources and operations** → **Serving runtimes** \(for ServingRuntimes\) or **Settings** → **Model resources and operations** → **LLM accelerator configurations** \(for LLMInferenceServiceConfigs\).

    2.  Confirm that the limited-support runtime or configuration displays with the **Limited support** badge.

7.  Verify that the annotations are correctly applied:

    ```terminal
    # For serving runtimes:
    $ oc get template vllm-runtime-fast-1 -o yaml | grep -A 2 "opendatahub.io/support-status"
    
    # For accelerator configurations:
    $ oc get llminferenceserviceconfig vllm-config-fast-1 -o yaml | grep -A 2 "opendatahub.io/support-status"
    ```

    **Example output**

    ```yaml
    opendatahub.io/support-status: unsupported
    opendatahub.io/unsupported-status-accepted: "true"
    opendatahub.io/fast-version: "1"
    ```


## Verification

-   The limited-support vLLM runtime is displayed in the OpenShift AI Dashboard with the **Limited support** badge.
-   Data scientists can see the runtime in model deployment workflows.
-   The `opendatahub.io/unsupported-status-accepted` annotation is set to `"true"` in the cluster resource.
-   Your Git commit history provides an auditable record of the acceptance decision.

## Additional resources

-   [Understanding vLLM runtime support levels](understanding-vllm-support-levels.md)
-   [Understanding limited-support runtime visibility and gating](unsupported-runtime-visibility.md)
