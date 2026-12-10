---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Platform component configuration {#provision-platform-components}

Configure the OpenShift AI platform components that your data scientists and engineers need so they can develop, train, deploy, and monitor AI/ML models.

After installing OpenShift AI, the platform provides a foundation but does not automatically enable every capability that your teams require. Without provisioning and configuring specific components, data scientists encounter missing services or unmet prerequisites when they begin working.

OpenShift AI provides a modular platform where each capability is provisioned independently to help you achieve the following goals:

**Self-service readiness**: Data scientists can begin working immediately, with the tools and services they need already available. **Right-sized platform**: Only the components relevant to your team’s workflows are enabled, reducing resource consumption and operational overhead. **Governed operations**: Components are configured with appropriate access controls, storage, and resource limits before teams begin using them.

## How OpenShift AI supports component provisioning {#_how_openshift_ai_supports_component_provisioning .section}

You can start with a minimal set of components and add more as your team’s needs grow. To provision the platform, review the following areas:

-   Prepare development environments by configuring workbench images with the tools and libraries your teams need.
-   Set up model serving by configuring KServe for general inference or LLM-D for optimized large language model serving.
-   Enable automation and training by setting up pipeline servers and the Kubeflow Training Operator for distributed training at scale.
-   Configure experiment tracking with MLflow so teams can log runs, compare results, and track model versions.
-   Establish model governance by configuring model registries for version control and model catalog sources to control model availability.
-   Provide governed model access by configuring Models-as-a-Service with subscription-based endpoints.
-   Enable AI application capabilities by configuring OGX for foundation model access or AutoRAG for RAG optimization.
-   Implement safety and monitoring by configuring TrustyAI for bias and drift detection and guardrails for content filtering.
