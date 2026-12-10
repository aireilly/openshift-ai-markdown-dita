---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Model endpoint integration {#integrating-with-a-model-endpoint}

Send inference requests to a deployed model endpoint to integrate model predictions into your applications. You can use REST, gRPC, or OpenAI-compatible APIs depending on the serving runtime and your application requirements.

A deployed model on its own does not deliver value until applications can consume its predictions. Without a clear integration path, teams encounter authentication failures, malformed requests against unfamiliar API schemas, and delays connecting model outputs to application logic.

OpenShift AI exposes deployed models as API endpoints and provides the following capabilities to simplify integration:

Consistent API access
:   Connect to any deployed model through a standard inference endpoint, regardless of the underlying serving runtime, so you can build integrations that work across model deployments.

Secure authentication
:   Protect model endpoints with token-based authentication so you can control access and meet security requirements without building custom auth layers.

Flexible protocol support
:   Choose the API protocol that fits your application architecture: OpenAI-compatible REST for chat and completion workflows, KServe v2 REST for structured prediction inputs, or gRPC for low-latency streaming.

## How OpenShift AI supports model endpoint integration {#_how_openshift_ai_supports_model_endpoint_integration .section}

After you deploy a model, OpenShift AI creates an inference endpoint that you can call from any HTTP or gRPC client. The integration workflow follows these steps:

1.  Locate the inference endpoint URL for your deployed model in the OpenShift AI dashboard or by querying the InferenceService resource.
2.  Retrieve your authentication token if token authentication is enabled on the endpoint.
3.  Choose the API format that matches your serving runtime and use case: OpenAI-compatible endpoints for chat and text generation, KServe v2 for general-purpose model inference, or gRPC for high-throughput scenarios.
4.  Send inference requests using standard tools such as `curl`, Python HTTP libraries, or OpenAI-compatible client SDKs.
5.  Parse the response payload and integrate model predictions into your application logic.
