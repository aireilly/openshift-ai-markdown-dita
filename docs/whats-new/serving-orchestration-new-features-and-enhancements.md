---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Serving Orchestration {#serving-orchestration-new-features-and-enhancements}

Serving Orchestration in Red Hat OpenShift AI 3.6 includes the following new features and enhancements.

Multi-model serving on shared infrastructure for predictive AI models
:   Red Hat OpenShift AI now supports multi-model serving on shared pod infrastructure for predictive AI workloads. This feature allows multiple small models, such as classification, regression, and forecasting models, to share pod resources, reducing the fixed overhead that comes with running a dedicated pod per model.

ClusterServingRuntime support for simplified model deployment
:   OpenShift AI now includes cluster-scoped ClusterServingRuntime \(CSR\) resources as the default mechanism for delivering platform-managed model serving runtimes. Eleven default CSRs are installed at cluster scope, covering vLLM \(CUDA, ROCm, Gaudi, CPU, and Spyre variants\), MLServer, MLServer CUDA, and OpenVINO Model Server.

    You can now deploy models via the Kubernetes API \(`kubectl apply`\) by referencing a CSR directly in your InferenceService manifest — no Dashboard interaction or per-namespace ServingRuntime setup required. This enables CLI and GitOps-based model deployment workflows that were previously only possible through the Dashboard.

    When you deploy a model through the OpenShift AI dashboard, the CSR spec is automatically copied into a namespace-scoped ServingRuntime as a frozen snapshot, ensuring that CSR updates do not affect existing deployments. Both CSR-based and existing Template-based runtimes coexist — no migration is required.
