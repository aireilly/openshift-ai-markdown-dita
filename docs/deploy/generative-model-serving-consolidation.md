---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Unified generative model serving {#generative-model-serving-consolidation}

You can deploy models by using a UI wizard with a single **Deploy model** entry point for all generative AI models. When you select **Generative AI** or **Distributed inference with llm-d** from the model framework radio button options, the wizard guides you through the following:

-   Selecting a deployment topology appropriate for your model size and hardware constraints
-   Configuring hardware profiles and accelerator resources \(for single-node deployments\)
-   Optionally applying advanced routing configurations for production workloads
-   Deploying the model with validated configuration templates

This approach replaces manual YAML editing with template-based deployment, reducing errors and enabling self-service deployment for data scientists who do not have deep Kubernetes expertise.

**Benefits of template-based deployment**

The wizard-driven approach with topology selector provides several benefits over the YAML-only workflow:

Reduced deployment errors
:   Pre-validated configuration templates for each topology type eliminate common YAML syntax errors, missing required fields, and incompatible resource specifications.

Faster time to deployment
:   Users can deploy LLM models in minutes rather than hours spent constructing and debugging custom YAML configurations.

Self-service for data scientists
:   Data scientists and ML engineers can deploy models without requiring platform administrator assistance for each deployment, while administrators retain control over available topology and router configuration templates.

Consistent platform usage
:   All generative AI models follow the same deployment workflow regardless of the underlying runtime \(KServe, vLLM, or llm-d\), reducing training requirements and onboarding time.

**Administrator control**

While the wizard simplifies deployment for end users, platform administrators maintain control over available deployment options through `LLMInferenceServiceConfig` template management:

-   Administrators create topology configuration templates that define resource limits, worker configurations, and scheduling policies for each deployment pattern
-   Administrators create router configuration templates that provide advanced routing capabilities for production workloads
-   Non-single-node topologies are disabled in the wizard until administrators create the required configuration templates, preventing users from attempting deployments that exceed cluster capacity
