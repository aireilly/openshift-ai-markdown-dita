---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Models-as-a-Service authorization policies {#maas-authorization-policies}

In Red Hat OpenShift AI, you can use Models-as-a-Service \(MaaS\) authorization policies in combination with subscriptions to control user access to model endpoints through the API gateway.

A subscription gives groups quota for specific models with token rate limits. An authorization policy is required to authorize groups to access model endpoints through the API gateway.

!!! important
    Both a subscription and an authorization policy are required for users to access models through Models-as-a-Service:

    -   **Subscription**: Defines quota for models with token rate limits.
    -   **Authorization policy**: Authorizes groups to access model endpoints through the API gateway.

    Without an authorization policy, users receive 403 Forbidden errors even if they have a valid subscription.

An authorization policy consists of the following components:

Name
:   A unique identifier for the policy.

Description
:   An optional description explaining the purpose of the policy.

Groups
:   The groups authorized to access model endpoints through this policy. Groups can come from OpenShift Group objects or external OIDC providers depending on the authentication method.

Models
:   The model endpoints that authorized groups can access.

Phase
:   The current status of the policy: `Pending`, `Active`, `Degraded`, `Failed`, or `Invalid`.

When you create a subscription, you can optionally create a matching authorization policy automatically by selecting the **Create matching authorization policy** checkbox. This creates an authorization policy with the same groups and models as the subscription, ensuring that users can immediately access the models included in their subscription.

**Authorization policy lifecycle**

-   **Creating policies**: Create authorization policies manually or automatically when creating a subscription.
-   **Active phase**: When a policy is in `Active` phase, the specified groups can access the configured model endpoints through the API gateway.
-   **Failed phase**: If a policy enters `Failed` phase, check the policy status conditions for error messages.
-   **Updating policies**: You can add or remove groups and models from existing policies. Changes take effect after the Authorino cache expires. The cache time-to-live \(TTL\) is configured by the controller.
-   **Deleting policies**: Deleting an authorization policy revokes API gateway access for all groups in that policy after the Authorino cache expires.

**Gateway-scoped authentication architecture:**

In OpenShift AI 3.5 and later, MaaS uses a single gateway-scoped `AuthPolicy` named `maas-gateway-auth` per tenant gateway. This `AuthPolicy` aggregates authentication and authorization rules for all models served through the tenant’s gateway, replacing the per-model `AuthPolicy` pattern used in earlier releases.

The gateway-scoped `AuthPolicy` enforces the following rules through CEL expressions:

-   API key validation and OIDC token verification
-   Subscription checks for model access
-   Group membership validation
-   Tenant-gateway isolation to prevent cross-tenant access

Model identity is resolved dynamically at the gateway level. End-user authentication behavior is unchanged: a valid API key or OIDC token, an active subscription, and an authorized group are required to access a model.

!!! note
    Legacy per-model `AuthPolicy` resources are automatically cleaned up by the controller on the first reconciliation after upgrade to OpenShift AI 3.5. The gateway-scoped `AuthPolicy` requires Kuadrant v1.4.2 or later for `spec.defaults.rules` support.

!!! note
    Authorization policies are managed as Models-as-a-Service \(MaaS\) custom resources in OpenShift. You can manage them through the OpenShift AI dashboard or using OpenShift CLI \(`oc`\).
