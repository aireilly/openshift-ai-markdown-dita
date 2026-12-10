---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Authentication methods {#choosing-authentication-method}

NeMo Guardrails supports the following authentication methods for downstream models: plain text API keys in configuration or API keys from Kubernetes secrets. Use Kubernetes secrets for production deployments.

NeMo Guardrails provides the following main methods to specify model API keys:

-   Hard-code the API key directly into the model configuration, using `models.parameters.api_key`. This is the simplest method, however requires storing API keys in a plain text `ConfigMap`. Do not use it for production use cases.
-   Use an Kubernetes secret to store the API token, include the secret token as an environment variable to the NeMo Guardrails server, and then specify a `models.api_key_env_var` in the NeMo Guardrails configuration. Use this option to securely provide NeMo Guardrails with a dedicated token to your model.

!!! note
    For production deployments, authenticate NeMo Guardrails to downstream models by storing API keys in Kubernetes secrets and referencing them as environment variables. This requires you to do the following:

    -   Set up authentication either by using a generic token or a service account token.
    -   Configure NeMo Guardrails to use a Kubernetes secret to store the created API token.
