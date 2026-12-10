---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Introduction to OpenShift AI {#discover-openshift-ai}

Red Hat OpenShift AI is an enterprise AI platform for building, training, deploying, and governing predictive, generative, and agentic AI systems at scale across hybrid cloud environments.

Part of the Red Hat AI Inference and Red Hat AI Factory portfolios, OpenShift AI is built on Red Hat OpenShift. It brings data scientists, AI engineers, and developers together with the IT oversight that they need to develop, train, and fine-tune models, deliver AI-enabled applications and agentic systems, and move AI from experiment to production faster. The platform provides comprehensive MLOps, GenAIOps, and AgentOps capabilities. It offers consistent deployment and lifecycle management, optimized inference performance, and efficient resource use across on-premise, edge, and public cloud environments.

## What you can achieve {#_what_you_can_achieve .section}

OpenShift AI helps you address the challenges that organizations face when they operationalize AI:

-   **Build and customize models faster.** Experiment in managed JupyterLab workbenches with supported frameworks, connect private data to models with retrieval-augmented generation \(RAG\), and fine-tune models with distributed training and InstructLab.
-   **Serve models efficiently at scale.** Reduce the cost of inference with optimized serving engines such as vLLM, distributed inference with the llm-d framework, quantization, and Models-as-a-Service.
-   **Operationalize agentic AI.** Connect agents to models, tools, and data through a unified API layer, and trace agent behavior end to end with AgentOps capabilities built on MLflow.
-   **Govern and secure AI.** Manage model lifecycles with a central catalog and registry, validate models before deployment, apply guardrails, and monitor performance, drift, and bias in production.
-   **Run AI where your data lives.** Deploy on-premise, at the edge, or in disconnected and air-gapped environments, and use NVIDIA, AMD, and Intel accelerator hardware.

## What is included {#_what_is_included .section}

OpenShift AI provides an integrated set of components that share the identity, networking, and resource management of your OpenShift cluster:

-   **Workbenches** provide managed JupyterLab environments with securely built default images, support for custom images, and common frameworks such as TensorFlow and PyTorch.
-   **AI pipelines** automate and version machine learning workflows so that runs are reproducible and auditable.
-   **Model serving runtimes** deploy predictive and generative models by using optimized engines such as vLLM and llm-d, or custom runtimes that you add.
-   **Model catalog and model registry** provide a curated library of models and a central repository for registering, versioning, and governing model lifecycles.
-   **Models-as-a-Service \(MaaS\)** gives AI engineers self-service API access to approved models through a managed gateway, with usage tracking for showback and quota enforcement.
-   **MLflow** provides experiment tracking, model observability, and end-to-end traceability for models, applications, and agents.
-   **Feature store** provides consistent, reusable feature definitions that reduce redundant data preparation and training-serving skew.
-   **AI safety and security tooling** includes NeMo Guardrails for runtime protection, Garak for adversarial vulnerability scanning, and evaluations for benchmarking models, RAG pipelines, and agents.
-   **Dashboard experiences** include the AI hub for model and performance insights and the gen AI studio playground for prototyping generative AI applications.

## Who uses OpenShift AI {#_who_uses_openshift_ai .section}

-   **Data scientists and AI engineers** build, train, and fine-tune models, run data science experiments, and evaluate models and AI applications.
-   **Developers** integrate models into applications and build agentic systems by using APIs and tools such as MCP servers.
-   **Platform administrators and IT operations teams** manage users with an existing OpenShift identity provider, provision accelerators and other resources, control costs, and enforce governance and security requirements.

## Deployment options {#_deployment_options .section}

OpenShift AI has a **self-managed software** deployment option that you can install. You can install OpenShift AI Self-Managed in a self-managed environment such as OpenShift Container Platform, or in Red Hat-managed cloud environments such as Red Hat OpenShift Dedicated with a Customer Cloud Subscription for AWS or GCP, Red Hat OpenShift Service on Amazon Web Services \(ROSA classic or ROSA HCP\), or Microsoft Azure Red Hat OpenShift. You can also deploy workloads in disconnected, air-gapped, and edge environments to meet data sovereignty, regulatory, and security requirements.

For information about supported software platforms, components, and dependencies, see the Supported Configurations Knowledgebase article.

## Additional resources

-   [Red Hat OpenShift AI: Supported Configurations](https://access.redhat.com/kb/7133798)
