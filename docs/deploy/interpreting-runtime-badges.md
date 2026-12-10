---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Serving runtime badges {#serving-runtime-badge-reference}

Visual badges in the model deployment wizard indicate vLLM runtime and accelerator configuration support levels, versions, and build types, helping you select appropriate resources for production workloads versus experimentation with newer features.

**Badge types**

The runtime selection dropdown in the model deployment workflow displays the following badge types:

-   **Limited support badge**

    Indicates the runtime has a 1-month support coverage window after release. Your administrator has accepted the risk and enabled this limited-support runtime for your use.

-   **Version badge \(for example, "0.6.1"\)**

    Shows the upstream vLLM version number. Higher version numbers indicate newer vLLM features and model format support.

-   **Fast-N badge \(for example, "fast-1"\)**

    Indicates a fast build iteration number. Higher fast-N numbers represent newer monthly fast builds.

-   **Pre-installed label**

    Indicates an Red Hat-provided runtime. Runtimes with the Pre-installed label are either GA runtimes \(stable, full lifecycle support\) or limited-support fast builds.

-   **No Pre-installed label**

    Indicates a user-created custom runtime with no Red Hat support. Verify internal support coverage before using custom runtimes.


**Badge combinations and support levels**

<table>
<thead>
<tr><th>Badge combination</th><th>Support level</th><th>Recommended use</th></tr>
</thead>
<tbody>
<tr><td><p>Pre-installed + Limited support + Version + Fast-N</p></td><td><p>Limited support (1 month)</p></td><td><p>Experimentation, accessing newest vLLM features, non-critical workloads</p></td></tr>
<tr><td><p>Pre-installed + Version</p></td><td><p>Full GA support</p></td><td><p>Production workloads requiring long-term support</p></td></tr>
<tr><td><p>No Pre-installed label</p></td><td><p>No Red Hat support</p></td><td><p>Use only with internal maintenance expertise</p></td></tr>
</tbody>
</table>

## Additional resources

-   [Understanding vLLM runtime support levels](understanding-vllm-support-levels.md)
-   [Deploying models on the single-model serving platform](deploying-models-on-the-model-serving-platform.md)
