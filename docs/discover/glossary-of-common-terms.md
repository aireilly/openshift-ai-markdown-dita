---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Glossary of common terms {#glossary-of-common-terms}

This glossary defines common terms for Red Hat OpenShift AI.

accelerator
:   A specialized hardware component, such as a GPU, TPU, or specialized AI accelerator \(for example, Intel Gaudi, AMD Instinct\), designed to offload compute-intensive tasks from the CPU to increase processing efficiency. In OpenShift AI, administrators use accelerator profiles to configure and manage user access to these hardware resources.

Agent Card
:   A machine-readable metadata document \(typically in JSON format\) that describes an AI agent’s identity, capabilities, supported protocols, and authentication requirements. Agent Cards enable dynamic agent discovery and are a core component of the A2A protocol.

agent identity
:   The set of credentials, roles, and permissions assigned to an AI agent, distinct from the identity of the user who invoked it. Agent identity enables fine-grained access control, auditability, and least-privilege enforcement for autonomous agent actions.

agent operations \(AgentOps\)
:   A framework for monitoring and managing AI agents in real time, providing visibility into agent decision-making processes, identity-based access control, safety guardrails, and lifecycle management for autonomous agent workflows.

agent registry
:   A centralized catalog where teams can publish, discover, browse, and govern deployed AI agents. An agent registry provides visibility into what agents exist, what they do, and who owns them, preventing duplication and enabling reuse across an organization.

agent sandbox
:   An isolated execution environment in which an AI agent runs with restricted access to system resources, network, and tools. Sandboxing contains the blast radius of unintended agent actions and enforces security boundaries between agent workloads and the host system.

Agent-to-Agent protocol \(A2A\)
:   An open protocol that enables AI agents to communicate, discover each other’s capabilities, and collaborate on tasks across different frameworks and vendors. A2A uses Agent Cards for capability advertisement and supports secure, asynchronous multi-agent workflows.

Agentic AI
:   AI systems capable of independent reasoning, planning, and tool execution to carry out complex tasks with limited supervision.

agentic loop
:   The iterative cycle in which an AI agent perceives its environment, reasons about the next action, executes that action \(often via tool calls\), observes the result, and repeats until the task is complete or a termination condition is met.

AI agent \(Autonomous Agent\)
:   A software system that uses AI to perceive its environment, make decisions, and take actions to achieve specific goals with minimal human intervention.

AI Gateway
:   A centralized service that provides a unified interface for accessing multiple AI models and services, handling request routing, authentication, rate limiting, and monitoring.

AI pipelines
:   A workflow engine used to define, schedule, and automate repeatable sequences of tasks, such as data preprocessing, model training, and evaluation.

artificial intelligence \(AI\)
:   The capability to acquire, process, create, and apply knowledge to make predictions, recommendations, or decisions.

AutoRAG
:   A framework for constructing and optimizing retrieval-augmented generation \(RAG\) pipelines, automating the configuration and tuning of RAG components to improve retrieval accuracy and generation quality.

bias detection
:   The process of calculating fairness metrics to identify when an AI model produces unfair or discriminatory outcomes based on sensitive attributes.

chunking
:   The process of splitting documents into smaller, semantically meaningful segments for ingestion into a vector database. Chunk size and overlap strategy directly affect retrieval quality in RAG pipelines.

Confidential Containers \(CoCo\)
:   A Kubernetes-native framework that runs container workloads inside hardware-backed Trusted Execution Environments \(TEEs\), providing memory encryption and attestation. Used for AI workloads that require protection of model weights or sensitive data from infrastructure operators.

connection type
:   The type of external source to connect to from a project, such as an OCI-compliant container registry, S3-compatible object storage, or Uniform Resource Identifiers \(URIs\).

context window
:   The maximum number of tokens a language model can process in a single inference call, encompassing both the input prompt and the generated output. Context window size determines how much information \(retrieved documents, conversation history, tool results\) an agent can reason over at once.

continuous batching
:   A serving optimization technique that dynamically groups individual inference requests into batches as they arrive, improving throughput and GPU utilization without requiring clients to wait for a full batch to form before processing begins.

custom resource \(CR\)
:   An extension of the Kubernetes API that creates a specific instance of a Custom Resource Definition \(CRD\). Custom resources allow users to introduce custom objects into an OpenShift cluster that behave like native Kubernetes objects \(such as pods or services\).

custom resource definition \(CRD\)
:   A Kubernetes API resource that defines a new, unique object type \(Kind\) within an OpenShift cluster. Creating a CRD allows the Kubernetes API server to manage the lifecycle of custom resources associated with that definition.

data connection
:   A configuration that stores the parameters required to connect to an S3-compatible object storage, database or OCI-compliant container registry from a project.

data science project
:   A dedicated workspace used to organize and isolate all resources related to a data science initiative, including workbenches, connections, and pipelines.

Direct Preference Optimization \(DPO\)
:   A model alignment technique that trains language models directly on preference pairs \(preferred versus rejected responses\) without requiring a separate reward model, offering a simpler alternative to RLHF for fine-tuning model behavior.

disaggregated compute-cluster scaling
:   An architecture pattern that separates compute resources from storage and allows independent scaling of different components in a distributed system, optimizing resource utilization and cost efficiency.

disconnected data federation
:   A capability that enables querying and combining data from multiple sources in a disconnected or air-gapped environment without requiring direct network connectivity to external data stores.

disconnected environment
:   A deployment environment on a restricted or air-gapped network without an active internet connection.

distributed orchestration stack \(CodeFlare, Ray, Kueue\)
:   A collection of frameworks that coordinate and manage distributed computing tasks across multiple nodes, including CodeFlare for simplified distributed training, Ray for general-purpose distributed computing, and Kueue for batch job queueing.

distributed workloads
:   Workbench, machine learning or data processing, or model serving workloads that are partitioned and executed simultaneously across multiple nodes or GPUs within an OpenShift AI cluster.

Docling
:   A document processing tool that converts unstructured documents into machine-readable data at scale while preserving lineage and traceability from source documents to processed outputs.

drift detection
:   The process of monitoring a deployed model’s predictions or behavior over time to identify degradation caused by changes in input data distributions \(data drift\) or shifts in the relationship between inputs and outputs \(concept drift\).

embedding
:   A dense numerical representation of text or other data, expressed as a vector of floating-point numbers. Embedding models, which are neural networks, convert input data into embeddings that capture semantic meaning, enabling similarity-based retrieval. In Red Hat OpenShift AI, embeddings are generated by a configured embedding model and stored in a vector database so that the most relevant content can be retrieved in response to a query.

EvalHub
:   A unified interface and API for assessing, benchmarking, and certifying AI models, providing immutable assets that create a verifiable, auditable record of model performance and evaluation results.

fine-tuning
:   The process of adapting a pre-trained foundation model to a specific task, for example either through full fine-tuning or parameter-efficient fine-tuning \(PEFT\).

foundation model
:   A large AI model trained on broad, general-purpose data that can be adapted to a variety of downstream tasks.

function/tool calling
:   A capability that enables language models to invoke external functions or APIs to perform specific tasks, such as retrieving information, executing calculations, or interacting with external systems.

generative AI operations \(GenAIOps\)
:   Operational practices and tooling specifically designed for managing generative AI systems, including monitoring, governance, and lifecycle management of large language models and generative AI applications.

graphics processing unit \(GPU\)
:   A specialized hardware accelerator designed with a parallel architecture to rapidly manipulate memory and process data simultaneously. While originally designed for rendering graphics, GPUs are heavily utilized in machine learning for acceleration during model training, fine-tuning, and inference workloads.

grounding
:   The practice of anchoring a language model’s outputs to verifiable data sources, reducing hallucinations by constraining generation to facts retrieved from documents, databases, or APIs rather than relying solely on the model’s parametric knowledge.

guardrails
:   A set of safety, security, and compliance mechanisms integrated into the AI lifecycle or inference pipeline to evaluate, validate, and sanitize user prompts and model outputs. Guardrails ensure that generative AI models operate within predefined operational, ethical, and corporate boundaries, helping to mitigate risks such as toxic content, hallucinations, jailbreaking, and accidental data leakage.

GuideLLM
:   A tool for evaluating large language model performance and quality metrics.

hallucination
:   An output from a language model that is fluent and plausible but factually incorrect, fabricated, or unsupported by the provided context. Hallucinations are a primary risk in production AI systems, mitigated through techniques such as RAG, grounding, and guardrails.

hardware profile
:   A configuration in OpenShift AI that specifies the type and quantity of hardware accelerators to be allocated to a workbench, pipeline, or model server.

hardware-agnostic runtime execution
:   The capability to run AI workloads on different hardware platforms without requiring code changes, abstracting the underlying compute infrastructure.

hybrid cloud foundation
:   An infrastructure architecture that seamlessly integrates on-premises data centers with public and private cloud resources, enabling workload portability and unified management.

hybrid-cloud data persistence
:   Storage solutions that maintain data consistency and availability across on-premises and cloud environments, supporting data mobility and resilience.

inference
:   The real-time or batch process of executing data through a deployed, trained machine learning model to generate a prediction, classification, or token generation output. In production systems, inference is enabled through model serving platforms like KServe and ModelMesh.

inference server
:   The underlying software engine or container process \(such as vLLM, Caikit, or Triton Inference Server\) that hosts a model, handles high-throughput API routing, manages memory optimizations like KV caching, and executes the mathematical transformations required for inference.

jailbreak
:   An adversarial technique that manipulates a language model into bypassing its safety instructions and behavioral constraints, typically through crafted prompts that exploit the model’s instruction-following behavior to produce prohibited or harmful outputs.

Kata Containers
:   A container runtime that launches each container inside a lightweight virtual machine, providing hardware-enforced isolation between workloads. In OpenShift AI, Kata Containers \(via OpenShift Sandboxed Containers\) provide VM-level isolation for high-security agent workloads.

KServe
:   A Kubernetes-native model serving framework providing scalable, standards-based inference.

KV cache
:   A memory structure that stores previously computed key-value pairs from a transformer model’s attention layers during autoregressive generation. Reusing cached KV pairs avoids redundant computation for earlier tokens, significantly accelerating inference. Techniques like PagedAttention and prefix caching optimize KV cache memory management.

Large Language Model Distributed \(LLM-D\)
:   An open-source orchestration and scheduling framework designed for Kubernetes to optimize, scale, and manage large language model inference across high-performance cluster infrastructure. Integrated into cloud-native AI stacks like OpenShift AI, LLM-D optimizes hardware utilization by disaggregating compute-heavy prefill phases from memory-bandwidth-heavy decode phases and implementing prefix-cache-aware routing to minimize time-to-first-token \(TTFT\).

large language model \(LLM\)
:   A type of generative foundation model trained on vast amounts of text data, featuring billions of parameters, designed to understand, process, and generate human-like natural language or code.

Low-Rank Adaptation \(LoRA\)
:   A parameter-efficient fine-tuning technique that freezes the pre-trained model weights and injects trainable low-rank matrices into each transformer layer, enabling task-specific adaptation with a fraction of the memory and compute required for full fine-tuning.

machine learning \(ML\)
:   A subfield of artificial intelligence focused on developing algorithms that enable computers to learn patterns from data without explicit programming.

MCP Gateway
:   A centralized proxy that manages access to multiple MCP servers, providing authentication, authorization, rate limiting, usage tracking, and discovery of available tools. The gateway enables platform-level governance over which agents can access which tools under what conditions.

MCP server
:   A service that implements the Model Context Protocol server specification, exposing tools, resources, or prompts that AI agents can call. Each MCP server provides a well-defined interface to a specific capability \(database access, API integration, file operations\) that agents discover and call at runtime.

MLflow
:   An open-source platform for managing the end-to-end machine learning lifecycle, including experiment tracking, model versioning, deployment, and collaboration.

MLOps \(machine learning operations\)
:   A set of practices and cultural philosophies that unifies machine learning system development \(Dev\) and system operations \(Ops\). MLOps standardizes and automates the continuous integration, continuous delivery \(CI/CD\), deployment, monitoring, and governance of machine learning lifecycles in production.

MLServer
:   An inference server designed for production machine learning workloads that supports multiple frameworks and provides features such as adaptive batching and metrics collection.

model
:   In a machine learning context, a set of functions and algorithms that have been trained and tested on a data set to provide predictions or decisions.

Model-as-a-Service \(MaaS\)
:   A deployment model that provides access to pre-trained AI models through APIs, enabling users to consume model capabilities without managing the underlying infrastructure.

model catalog
:   A curated, user-facing directory within OpenShift AI where data scientists can discover, evaluate, and select verified generative AI and foundation models appropriate for their business use cases.

Model Context Protocol \(MCP\)
:   A protocol that creates a standardized communication channel between AI agents and enterprise data sources, enabling agents to access live data, APIs, and tools with identity-based access control and built-in guardrails.

model registry
:   A centralized repository and metadata service used to manage the lifecycle of machine learning models. It tracks model lineages, versions, training hyperparameters, performance metrics, and deployment states from development through to production.

model server
:   An operational component in OpenShift AI \(configured either as a single-model platform via KServe or a multi-model platform via ModelMesh\) that wraps an inference server engine inside a Kubernetes pod to expose network endpoints for serving models.

model serving
:   The practice of making a trained model accessible as a networked service to enable inference. Real-world applications send inference requests to the service using a REST or gRPC API and receive predictions.

model-serving runtime
:   The designated software environment or framework configurations used to prepare and optimize a specific model format \(such as ONNX, TensorFlow, or Hugging Face weights\) for inference deployment.

ModelMesh
:   A multi-model serving framework optimized for high-density, cost-efficient deployment of many models.

multi-agent orchestration
:   A framework for coordinating multiple AI agents to collaborate on complex tasks, managing their interactions, workflows, and shared context.

multi-model serving platform \(ModelMesh\)
:   A serving architecture that efficiently hosts multiple models on shared infrastructure, providing dynamic model loading, intelligent placement, and resource optimization.

neural processing unit \(NPU\)
:   A specialized processor designed specifically for accelerating neural network operations and AI computations, optimized for matrix operations and tensor processing.

notebook
:   An interactive document that contains executable code, descriptive text, visualizations, and computational outputs used for data science experimentation and analysis.

notebook image
:   A container image that includes preinstalled tools, libraries, and an integrated development environment for developing machine learning models in a notebook interface.

notebook interface
:   An interactive document that contains executable code, descriptive text for that code, and the results of any code that is run.

object storage
:   A method of storing data, typically used in the cloud, in which data is stored as discrete units, or objects, in a storage pool or repository that does not use a file hierarchy but that stores all objects at the same level.

OGX \(formerly known as Llama Stack\)
:   A unified AI runtime environment that simplifies the deployment and management of generative AI workloads in Red Hat OpenShift AI. OGX integrates model inference, embedding generation, vector storage, and retrieval services into a single stack that is optimized for retrieval-augmented generation \(RAG\) and agent-based AI workflows. In Red Hat OpenShift AI, the OGX Operator manages the deployment lifecycle of these components.

OGXServer
:   A custom resource that declares the runtime configuration for an OGX server, including model providers, embedding configuration, vector storage, and persistence settings. When you create an OGXServer instance, the OGX Operator deploys and manages the corresponding OGX server in your Red Hat OpenShift AI project.

OpenShell
:   An agent-aware sandboxing platform that provides policy-controlled, isolated execution environments for AI agents. OpenShell enforces fine-grained restrictions on system calls, network access, and tool availability.

OpenShift Container Platform cluster
:   A deployment of OpenShift Container Platform consisting of control plane and worker nodes that provides the underlying infrastructure required to run OpenShift AI and its workloads.

OpenTelemetry \(OTel\)
:   A vendor-neutral observability framework for generating, collecting, and exporting telemetry data \(traces, metrics, logs\). In agentic AI systems, OpenTelemetry provides end-to-end visibility into agent decision chains, tool invocations, and latency across multi-step workflows.

operator \(OpenShift Operator\)
:   A method of packaging, deploying, and managing a Kubernetes application that extends the Kubernetes API to create, configure, and manage complex stateful applications on behalf of a Kubernetes user.

PagedAttention
:   A memory optimization algorithm used by vLLM that improves GPU utilization during inference by efficiently managing attention key-value caches in paged memory blocks.

persistent storage
:   A persistent volume that retains files, models or other artifacts across components such as model deployments, AI pipelines and workbenches.

persistent volume claim \(PVC\)
:   A request for storage in the cluster by a user.

pipeline
:   A repeatable sequence of automated steps for machine learning workflows.

prefix caching
:   An inference optimization that detects when multiple requests share the same prompt prefix \(system prompt, few-shot examples\) and reuses the computed KV cache for that prefix, reducing redundant computation and improving time to first token.

project
:   An organizational container for all data science resources in OpenShift AI, scoped to a Kubernetes namespace.

prompt injection
:   An attack in which adversarial content embedded in user input, retrieved documents, or tool outputs causes a language model to override its system instructions, potentially executing unauthorized actions or leaking sensitive information.

quantization
:   A model optimization technique that converts model weights and activations from high-precision data types \(such as 32-bit floating-point\) to lower-precision formats \(such as 8-bit or 4-bit integers\), reducing memory consumption and accelerating inference with minimal accuracy loss.

red teaming
:   The practice of systematically probing AI systems with adversarial inputs to discover safety vulnerabilities, bias, harmful outputs, or exploitable behaviors before deployment. Red teaming exercises may be manual \(human testers\) or automated \(model-driven attack generation\).

Reinforcement Learning from Human Feedback \(RLHF\)
:   A training technique that aligns language model outputs with human preferences by training a reward model on human rankings of model responses, then using reinforcement learning to optimize the language model against that reward signal.

reranking
:   A stage in a RAG pipeline where a secondary model rescores and reorders the initially retrieved document chunks by relevance to the query, improving precision before the final set of chunks is passed to the language model for generation.

retrieval-augmented generation \(RAG\)
:   A technique for enhancing large language models \(LLMs\) by integrating domain-specific data sources into the model’s context at inference time. A RAG pipeline indexes content, builds an embedding store, retrieves the most relevant data in response to a query, and passes that data to the LLM alongside the user prompt. RAG enables models to produce accurate, verifiable answers grounded in data that was not included in the model’s original training.

Runtime Catalog
:   A repository of available model-serving runtimes that defines the execution environments and frameworks supported for deploying machine learning models.

serving
:   The process of hosting a trained machine learning model as a network-accessible service. Real-world applications can send inference requests to the service by using a REST or gRPC API and receive predictions.

ServingRuntime
:   A custom resource definition \(CRD\) that defines the templates for pods that can serve one or more particular model formats. Each ServingRuntime defines key information such as the container image, supported model formats, and runtime configuration settings.

single-model serving platform \(KServe\)
:   A model serving architecture optimized for deploying individual models with dedicated resources, providing autoscaling and serverless capabilities.

Skill
:   A reusable capability or tool that can be invoked by AI agents to perform specific tasks, such as searching, computation, or integration with external systems.

Sovereign AI
:   A compliance-aware AI infrastructure approach that provides clear data lineage, governance controls, and regulatory compliance features, enabling organizations to maintain sovereignty over their AI systems and data.

SPIFFE/SPIRE
:   SPIFFE \(Secure Production Identity Framework for Everyone\) is a standard for issuing cryptographic workload identities. SPIRE is its production-grade runtime implementation. Together they provide platform-agnostic identity for workloads and agents, enabling mutual TLS and fine-grained authorization without static credentials.

starter kit
:   A pre-built, opinionated agent template that bundles a framework configuration, tool integrations, and deployment manifests for a common use case \(such as a customer support agent or code assistant\), enabling developers to bootstrap a working agent quickly.

Synthetic Data Generation Hub \(SDG Hub\)
:   A framework for constructing synthetic data generation pipelines that produce high-quality, domain-specific datasets with validation and auditability for model training and fine-tuning.

Time to First Token \(TTFT\)
:   A latency metric measuring the elapsed time from when an inference request is submitted to when the first output token is generated. TTFT is critical for interactive agent workloads where perceived responsiveness depends on how quickly the model begins responding.

token exchange
:   An OAuth 2.0 mechanism \(RFC 8693\) in which a user’s credential is exchanged for a new, scoped token that an AI agent uses to access downstream services on behalf of that user. Token exchange enables least-privilege delegation without sharing the original credential.

tokenization
:   The process of breaking down text into smaller units called tokens, which serve as the basic units of processing for language models.

Training Hub
:   An algorithm-focused interface for large language model training that supports continual learning and reinforcement learning techniques while providing governance over datasets, training inputs, and model updates.

vector database
:   A database that stores data as dense numerical vectors, called embeddings, and supports efficient similarity search across those vectors. Vector databases are a core component of retrieval-augmented generation \(RAG\) pipelines, providing the retrieval layer that matches user queries to relevant stored content. In Red Hat OpenShift AI, supported vector databases include Milvus, Qdrant, and PostgreSQL.

vLLM
:   A high-throughput inference engine designed for running large language models. In Red Hat OpenShift AI, vLLM serves as the foundational engine for several single-model serving runtimes, optimizing LLM inference across GPUs, AI accelerators, CPUs, and other supported hardware.

workbench
:   An isolated environment for development and experimentation with ML models. Workbenches typically contain integrated development environments \(IDEs\), such as JupyterLab, RStudio, and Visual Studio Code.

workbench image
:   An image that includes preinstalled tools and libraries that you need for model development. Includes an IDE for developing your machine learning \(ML\) models.

YAML \(YAML Ain’t Markup Language\)
:   A human-readable data serialization language used for Kubernetes configurations.
