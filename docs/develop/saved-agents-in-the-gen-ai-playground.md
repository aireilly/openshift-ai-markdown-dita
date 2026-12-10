---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Saved agents in the gen AI playground {#saved-agents-in-the-gen-ai-playground}

!!! important
    Saved agents is a Developer Preview feature only. Developer Preview features are not supported by Red Hat in any way and are not functionally complete or production-ready. Do not use Developer Preview features for production or business-critical workloads. Developer Preview features provide early access to upcoming product features in advance of their possible inclusion in a Red Hat product offering, enabling customers to test functionality and provide feedback during the development process. These features might not have any documentation, are subject to change or removal at any time, and testing is limited. Red Hat might provide ways to submit feedback on Developer Preview features without an associated SLA.

When you are iterating on model configurations, tuning parameters, or comparing RAG strategies, rebuilding a complex playground setup from scratch is time-consuming. You can save a working playground configuration as a named agent so that you and your team can reload it later, use it as a baseline for variant experiments, or share it across the project.

A saved agent captures your model selection, inference parameters, MLflow prompt reference, retrieval augmented generation \(RAG\) knowledge sources, and Model Context Protocol \(MCP\) server connections as a single object scoped to your project namespace. Chat history, playground guardrail settings, and credential values are not included.

Saved agents are stored as Kubernetes resources in the project namespace, so all project members can view and load agents for that namespace. You can browse saved agents from the **Agents** tab on the **AI asset endpoints** page, or load one directly into the playground.

When you load a saved agent, the system validates that all referenced resources are still available. If any resource has been deleted or become unavailable, the playground displays a warning that identifies each missing resource and links to the relevant settings tab.
