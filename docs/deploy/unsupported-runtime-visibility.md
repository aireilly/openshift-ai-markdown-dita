---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Limited-support runtime visibility and gating {#unsupported-runtime-visibility}

Limited-support vLLM runtimes are hidden from data scientists until an administrator explicitly accepts the risk through an annotation-based gating mechanism. This prevents accidental deployment on limited-support runtimes without organizational approval.

OpenShift AI uses two annotations to control runtime visibility and acceptance:

-   `opendatahub.io/support-status: unsupported` - Marks a runtime as limited-support, requiring acceptance
-   `opendatahub.io/unsupported-status-accepted: "true"` - Indicates administrator acceptance

**Acceptance workflows**

Administrators can accept limited-support runtimes through two workflows:

-   **Dashboard workflow**:

    Go to **Settings** → **Model resources and operations** → **Serving runtimes** \(or **LLM accelerator configurations** for LLMInferenceServiceConfigs\) and toggle the runtime or configuration to enabled. A risk acceptance modal is displayed with the message: "The support coverage for this runtime is limited to 1 month after release." When you select "I understand" and click **Enable**, you automatically add the `opendatahub.io/unsupported-status-accepted: "true"` annotation.

-   **GitOps workflow**:

    Add both `opendatahub.io/support-status: unsupported` and `opendatahub.io/unsupported-status-accepted: "true"` annotations to the `metadata.annotations` section of a `ServingRuntime` or `LLMInferenceServiceConfig` YAML manifest. Commit and push to your GitOps repository. The runtime becomes visible immediately after sync, without requiring Dashboard interaction.


## Additional resources

-   [Enabling limited-support serving runtimes via Dashboard](enabling-unsupported-serving-runtimes-dashboard.md)
-   [Enabling limited-support serving runtimes via GitOps](enabling-unsupported-serving-runtimes-gitops.md)
-   [Model-serving runtimes](model-serving-runtimes.md)
-   [KServe Serving Runtimes](https://kserve.github.io/website/latest/modelserving/servingruntimes/)
-   [LLMInferenceService Configuration](https://kserve.github.io/website/docs/model-serving/generative-inference/llmisvc/llmisvc-configuration)
