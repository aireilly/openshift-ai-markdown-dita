---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Distributed Inference with llm-d core components {#llmd-core-components}

Distributed Inference with llm-d deploys a distributed inference stack through Helm charts packaged as OCI container images, integrating industry-standard Kubernetes components to provide intelligent model serving, secure communication, and scalable resource management.

The Distributed Inference with llm-d inference stack consists of the following core components:

Red Hat AI Inference
:   High-throughput, low-latency LLM inference engine that runs in worker pods and processes model inference requests.

KServe LLMISvc Controller
:   Kubernetes-native model serving control plane that defines the `LLMInferenceService` custom resource and manages model lifecycle, deployment orchestration, and operational governance. KServe reconciles the required serving state declared in the custom resource and coordinates component deployment. The vLLM model server exposes OpenAI-compatible APIs. Request routing decisions are handled by the llm-d router, also known as the Endpoint Picker \(EPP\).

llm-d router \(Endpoint Picker\)
:   Scheduling service that makes per-request routing decisions by integrating with the gateway through the ext-proc protocol. The scheduler uses a pluggable system of filters, scorers, and profile handlers to evaluate KV cache locality, queue depth, session affinity, and load distribution when selecting optimal model-serving pods.

Routing sidecar
:   Sidecar service deployed alongside each decode model-serving pod that orchestrates disaggregated inference execution. The routing sidecar coordinates prefill and decode stages, manages KV cache transfers between pods, and provides SSRF protection. The routing sidecar is optional and is only required for prefill-decode disaggregation deployments.

Gateway API with Red Hat Connectivity Link
:   Kubernetes standard API for traffic routing and load balancing, with the llm-d inference scheduling specification for intelligent request routing. Red Hat Connectivity Link provides the Gateway API implementation.

Istio/Sail Operator
:   Service mesh that provides mutual TLS \(mTLS\) encryption, traffic routing, and observability across the inference stack.

cert-manager
:   Automates Transport Layer Security \(TLS\) certificate management and provides a Certificate Authority for mutual TLS \(mTLS\) communication between inference components.

LeaderWorkerSet
:   Kubernetes workload API for coordinating multi-node distributed inference deployments across multiple AI accelerator nodes. LeaderWorkerSet manages pod topology and lifecycle for workloads that span multiple GPU nodes, such as Mixture of Experts \(MoE\) models with expert parallelism.

    !!! note
        The LeaderWorkerSet Operator is required for multi-node deployments with Distributed Inference with llm-d. Prefill-decode disaggregation uses the routing sidecar and EPP, not LeaderWorkerSet.
