---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Product features {#product-features}

Red Hat OpenShift AI provides capabilities that support the complete AI lifecycle, from model development and customization to production serving, governance, and infrastructure management.

## Develop and customize models {#_develop_and_customize_models .section}

Managed JupyterLab workbenches
:   Develop and test models in a managed JupyterLab environment. Use securely built default workbench images that include common Python libraries, TensorFlow, PyTorch, and CUDA, or configure custom images for project-specific requirements.

Collaboration with Git
:   Use JupyterLab's Git interface to collaborate with others and track changes to your code.

Model building and customization
:   Connect private data to models with retrieval-augmented generation \(RAG\). Improve model accuracy with distributed fine-tuning and InstructLab training, which provide model alignment tooling for contributing skills and knowledge to generative AI models.

Model catalog
:   Discover and evaluate generative AI models from a curated library to find the best fit for your use case.

Feature store
:   Reduce data preparation time with centralized, reusable feature sets. Shared feature definitions eliminate redundant feature engineering and training-serving skew.

## Serve models at scale {#_serve_models_at_scale .section}

Optimized model serving
:   Serve large language models \(LLMs\) at production scale with high throughput and low latency by using vLLM. Deploy predictive models with out-of-the-box and custom runtime servers, and reduce serving costs with LLM compressor quantization.

Distributed inference with llm-d
:   Achieve cost-efficient, predictable, and scalable inference for large models by using the open source llm-d framework.

Models-as-a-Service \(MaaS\)
:   Give AI engineers self-service API access to approved models through a managed, built-in gateway. Usage tracking gives administrators visibility into consumption patterns for showback, quota enforcement, and cost accountability.

Model-serving runtimes
:   Use the included runtimes, such as the OpenVINO Model Server runtime, or add custom runtimes to support additional model servers and frameworks.

## Build and operate agentic AI {#_build_and_operate_agentic_ai .section}

AgentOps with MLflow
:   Trace agent behavior end to end. MLflow integration logs LLM calls and tool use so that teams have comprehensive visibility into how agents reason and act.

Unified API layer
:   Connect agents to core platform services through model context protocol \(MCP\) servers and agentic APIs such as the Open Responses API.

MCP server governance
:   Govern and translate access to external tools that agents use, so that you can control which tools agents can reach.

AI hub and gen AI studio
:   Use dashboard experiences to review performance insights from third-party model validation in AI hub, and prototype generative AI applications in the gen AI studio playground.

## Govern, secure, and observe AI {#_govern_secure_and_observe_ai .section}

Model registry and governance
:   Register, version, and manage the lifecycle of predictive and generative AI models, MCP servers, metadata, and deployment artifacts from a central registry to support traceability and compliance.

AI safety and security
:   Filter toxic, biased, and off-topic inputs and outputs with runtime guardrails. Catch jailbreaks, prompt injections, and unsafe outputs before production by using automated adversarial vulnerability scanning powered by Garak and NeMo Guardrails.

Evaluation
:   Benchmark, score, and assess models, RAG pipelines, and AI agents before and during deployment by using EvalHub. Domain-specific evaluation collections replace ad hoc testing with reproducible, standardized evaluation suites.

Model observability
:   Monitor model health by tracking performance, data drift, and bias in real time. Pair runtime guardrails with LM-Eval and GuideLLM benchmarking, and capture audit trails through MLflow for governance and regulatory requirements.

## Automate AI workflows {#_automate_ai_workflows .section}

AI pipelines
:   Automate and version AI pipelines to eliminate manual handoffs and reduce human error. Each tracked run lets teams reproduce, audit, and optimize workflows from experimentation to production.

## Manage AI infrastructure {#_manage_ai_infrastructure .section}

Accelerator and hardware resource management
:   Maximize graphics processing unit \(GPU\) use and control costs with intelligent workload scheduling, quota enforcement, and priority-based access across NVIDIA, AMD, and Intel accelerator hardware. Hardware profiles give platform teams real-time visibility into GPU consumption while enabling data scientists to provision accelerators on demand.

Identity and access management
:   Use the authentication systems of your OpenShift cluster. By default, OpenShift AI is accessible to all users in your identity provider without separate credentials. Optionally, limit access and identify OpenShift AI administrators by using OpenShift groups.

Cluster operations and cost control
:   Configure and manage resources with your existing OpenShift knowledge. Apply cluster autoscaling to meet current needs and reduce costs, and automatically stop workbenches that have been idle for a period of time.

Disconnected installation
:   Install OpenShift AI Self-Managed in a disconnected environment by using a private registry in which you have mirrored the required images.

## Deploy anywhere {#_deploy_anywhere .section}

Hybrid cloud, edge, and disconnected deployments
:   Deploy portable AI workloads on-premise, in the public cloud, at the edge, or in air-gapped and disconnected environments to meet data sovereignty, regulatory, and security requirements.

Certified partner ecosystem
:   Extend AI capabilities with technology partners whose software is certified or validated to work with Red Hat OpenShift.
