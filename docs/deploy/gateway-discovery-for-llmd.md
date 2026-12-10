---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Configure Gateway API for Distributed Inference with llm-d {#gateway-discovery-for-llmd_gateway-discovery}

Choose the gateways that expose your llm-d models. You can pick them in the dashboard wizard or set them in YAML.

When you deploy an `LLMInferenceService` model, the **Gateway** field lists the gateways that your project can use. Pick one, pick several, or pick none. With none, the model uses the default gateway.

You can also change the gateways of a model after you deploy it. The wizard keeps each gateway that the model already uses, even one that you set in YAML.

The wizard picks from gateways that exist. It does not create them. To add a gateway, or to set which projects it serves, edit the `Gateway` resource itself.
