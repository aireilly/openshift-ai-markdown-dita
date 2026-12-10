---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# vLLM runtime support levels {#understanding-vllm-support-levels}

vLLM runtimes and accelerator configurations in OpenShift AI have three support levels: supported \(GA\), limited support \(fast builds\), and unsupported \(custom\), enabling you to balance production stability with access to newer features.

OpenShift AI provides vLLM runtimes at three distinct support levels, each suited to different use cases and risk tolerance levels.

Limited-support runtimes, also called fast builds, are Red Hat-built vLLM container images published to `registry.redhat.io/rhaii-early-access`. These runtimes are released more frequently than standard GA vLLM runtimes, providing faster access to upstream vLLM features and model format support.

Fast builds differ from custom runtimes in an important way:

-   **Limited-support runtimes** are built and maintained by Red Hat with a defined support coverage window \(1 month after release\).
-   **Custom runtimes** are created and maintained by users with no Red Hat support.

**Support levels**

-   **Supported \(GA\)**:

    Standard vLLM runtimes with full Red Hat support coverage for the entire OpenShift AI product lifecycle. These runtimes are stable, tested, and recommended for production workloads.

    **Identification**: "Pre-installed" label with version badge \(for example, "0.6.1"\). No "Limited support" or "fast-N" badges.

-   **Limited support \(fast builds\)**:

    Red Hat-built vLLM container images with support coverage for 1 month after release, where available in your version of OpenShift AI. These runtimes provide faster access to upstream vLLM features and model formats.

    **Identification**: "Pre-installed" label with "Limited support" badge, version badge \(for example, "0.6.1"\), and "fast-N" badge \(for example, "fast-1"\).

-   **Unsupported \(custom\)**:

    User-created serving runtimes with no Red Hat support coverage. Users are responsible for building, maintaining, and licensing these runtimes.

    **Identification**: No "Pre-installed" label.


**Badge indicators**

The OpenShift AI Dashboard displays badges to help you identify runtime and accelerator configuration support levels. These badges appear in two locations:

-   In the administrator view, these badges appear in **Settings** → **Model resources and operations** → **Serving runtimes** \(for ServingRuntime templates\) or **Settings** → **Model resources and operations** → **LLM accelerator configurations** \(for LLMInferenceServiceConfigs, requires `vLLMDeploymentOnMaaS` feature flag\).
-   In the data scientist view, these badges appear in the model deployment wizard **Serving runtime template** dropdown \(for ServingRuntimes\) or **Accelerator configuration** dropdown \(for LLMInferenceServiceConfigs\).

<table>
<thead>
<tr><th>Badge</th><th>Color</th><th>Meaning</th></tr>
</thead>
<tbody>
<tr><td><p>Limited support</p></td><td><p>Orange</p></td><td><p>1-month support window; administrator has accepted risk</p></td></tr>
<tr><td><p>Version badge (for example, "0.6.1")</p></td><td><p>Blue</p></td><td><p>Upstream vLLM version</p></td></tr>
<tr><td><p>fast-N (for example, "fast-1")</p></td><td><p>Yellow</p></td><td><p>Fast build iteration number</p></td></tr>
<tr><td><p>Pre-installed</p></td><td><p>Blue</p></td><td><p>Red Hat-provided runtime (GA or limited-support)</p></td></tr>
</tbody>
</table>

**Fast build versioning**

Fast builds use a versioning scheme indicated by the annotation `opendatahub.io/fast-version`. Current fast builds use sequential numeric versions:

-   `fast-1` - First fast build iteration
-   `fast-2` - Second fast build iteration
-   `fast-N` - Nth fast build iteration

    Each fast build corresponds to a specific upstream vLLM version, which is displayed in the OpenShift AI Dashboard with a version badge \(for example, "0.6.1"\).


**Serving architecture support**

Limited-support annotations work identically for both OpenShift AI serving architectures:

-   **`ServingRuntime` Templates** - Traditional `KServe` v1alpha1 model serving
-   **`LLMInferenceServiceConfig`** - `KServe``GenAI` architecture for LLM-specific serving

    Administrators can accept limited-support runtimes via the Dashboard or by adding annotations to GitOps manifests, regardless of which serving architecture they use.


## Additional resources

-   [Understanding unsupported runtime visibility and gating](unsupported-runtime-visibility.md)
-   [vLLM runtime badge reference](interpreting-runtime-badges.md)
-   [Adding a custom model-serving runtime](adding-a-custom-model-serving-runtime.dita)
-   [What is vLLM?](https://www.redhat.com/en/topics/ai/what-is-vllm)
