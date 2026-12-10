---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Gateway discovery for Distributed Inference with llm-d {#gateway-discovery-for-llmd-overview}

When you deploy an `LLMInferenceService` model, the wizard lists the gateways that your project can use. You can pick one or more of them, or none.

The **Gateway** field is on by default. It is in the **Advanced settings** step of the wizard for llm-d models. To hide it, a cluster admin can set the `llmGatewayField` dashboard option to `false`.

## What a gateway selection does {#what-a-gateway-selection-does .section}

The wizard adds each gateway that you pick to the `spec.router.gateway.refs` list of the `LLMInferenceService` resource. Each entry holds a `name` and a `namespace`. The model is then reachable through each of these gateways.

You do not have to pick a gateway. With no pick, the wizard writes an empty `gateway: {}` object. The model then uses the default gateway, `openshift-ai-inference` in the `openshift-ingress` namespace.

To send traffic to one listener of a gateway, set the `sectionName` field in YAML.

## Which gateways appear in the list {#which-gateways-appear-in-the-list .section}

A gateway is in the list only when both of these are true:

-   RBAC permissions: You can create `LLMInferenceService` resources in the project. If you cannot, the list is empty. The wizard does not show an error for this case.
-   Listener configuration: At least one listener on the gateway takes routes from the project namespace.

The `allowedRoutes.namespaces.from` field of a listener sets which namespaces it takes routes from:

`All`
:   The listener takes routes from any namespace.

`Same`
:   The listener takes routes only from the namespace of the gateway. This is the default when the field is not set.

`Selector`
:   The listener takes routes from each namespace whose labels match the selector.

So two users can see a different list. So can one user in two projects. An empty list does not tell you which check failed.

Each gateway is in the list once, as `<gateway_name> | <gateway_namespace>`, even when more than one of its listeners match. The label shows the Kubernetes name of the gateway, not a display name.

The gateway status, `Ready`, `NotReady`, or `Unknown`, does not stop you from picking a gateway. This lets you pick a gateway that is still starting up.

## Models-as-a-Service deployments {#models-as-a-service-deployments .section}

In the **Users** section of the wizard, you can pick **Subscribed users**. This shares the model through Models-as-a-Service \(MaaS\). The wizard then locks the **Gateway** field to `maas-default-gateway | openshift-ingress`. If you pick **Project members**, the wizard does not list the MaaS gateway.

## Gateway controllers {#gateway-controllers .section}

!!! note
    The system does not check for a given `GatewayClass` resource or its controller. The default OpenShift Gateway controller has all the llm-d features. Gateway controllers from other vendors might not work with llm-d.

## Additional resources

-   [Select gateways by using YAML](select-gateway-yaml.md)
-   [Create a secure inference gateway manually on OpenShift Container Platform](llmd-create-secure-inference-gateway-manually.md)
