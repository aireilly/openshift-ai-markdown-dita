---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Enforce safety policies on agent tool calls {#enforce-safety-policies-on-agent-tool-calls}

Centralize guardrail enforcement for AI agent tool calls at the Model Context Protocol \(MCP\) Gateway layer, so you can protect all agents with consistent safety policies without modifying each agent application.

AI agents that use external tools through the MCP need the same safety protections as direct model interactions: PII detection, prompt injection prevention, and content safety filtering. Without centralized enforcement, each agent application must implement its own guardrail logic, leading to inconsistent policy coverage, duplicated configuration, and increased maintenance burden as the number of agents grows.

NeMo Guardrails integrates with the MCP Gateway to intercept agent tool-call traffic at the infrastructure level, so all agents that route through the gateway are automatically protected by your safety policies.

## How OpenShift AI supports gateway-level guardrail enforcement {#_how_openshift_ai_supports_gateway_level_guardrail_enforcement .section}

When you configure the `NemoGuardrails` custom resource with an `mcpGateway` field, the TrustyAI operator discovers MCP Gateway resources and auto-provisions `EnvoyFilter` resources that route agent traffic through NeMo Guardrails for enforcement.

To enforce safety policies on agent tool calls:

-   Understand how NeMo Guardrails integrates with the MCP Gateway, including the discovery mechanism and deployment modes.
-   Configure the `NemoGuardrails` custom resource to discover your MCP Gateway and auto-provision guardrail enforcement filters.
