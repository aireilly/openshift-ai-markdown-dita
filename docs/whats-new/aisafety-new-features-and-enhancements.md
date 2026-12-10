---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# AI Safety {#GUID-07a4754b-63e6-46bf-962d-cf43a2c3fa8b}

AI Safety includes the following new features and enhancements.

The LightEval provider is available in EvalHub
:   The LightEval model evaluation provider in EvalHub is generally available in Red Hat OpenShift AI. Previously, LightEval was available only as a community-tier adapter without official Red Hat production support, release qualification, or enterprise container scanning. With this release, you can run fully supported evaluation jobs directly through the EvalHub REST API, receiving standardized evaluation cards and environment card reports. LightEval provides a number of capabilities, including multilingual evaluation, advanced mathematical reasoning, and instruction-following assessments.

EvalHub supports Kubernetes-native lifecycle events
:   EvalHub now emits Kubernetes events and applies status labels and annotations to Kubernetes Job resources when an evaluation starts, completes, fails, or breaches a threshold. Before this update, tracking evaluation lifecycle states required calls to the EvalHub REST API, making it incompatible with standard cluster tooling. With this enhancement, operators and GitOps workflows can monitor evaluations by using native Kubernetes tools like `kubectl`get events.

Monitor models with the Python-native TrustyAI service
:   The TrustyAI service is now a fully Python-native implementation that replaces the Java-based core. This migration simplifies operational deployments through a single runtime and reduced dependency chains, lowers the barrier to entry for AI and machine learning developers, and functions as a drop-in replacement for existing deployments. The service retains model monitoring capabilities, including KServe payload parsing, bias and drift metric computation, Prometheus integration, and data management. Drift detection includes improved streaming Kolmogorov-Smirnov and Maximum Mean Discrepancy algorithms

Inspect AI evaluation provider is available in EvalHub
:   EvalHub provides the AI Safety Institute \(AISI\) Inspect AI evaluation provider. This update was previously available only as a community contribution, Inspect AI provider is now delivered as an enterprise-grade container image built with container signing and automated vulnerability scanning. You can execute standardized model evaluations across reasoning, coding, and safety domains, and generate audit-ready governance reports, such as evaluation cards, citing AISI framework provenance to satisfy regulatory compliance requirements.
