---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Models-as-a-Service subscriptions {#maas-subscriptions}

In Red Hat OpenShift AI, you can use Models-as-a-Service \(MaaS\) subscriptions to manage quotas and token limits for AI model serving. With subscriptions, you can grant specific groups quotas for models with configurable token limits based on user group membership.

!!! note
    In OpenShift AI 3.3, MaaS used a tier-based model for access control. Starting with OpenShift AI 3.4, tiers have been replaced with subscriptions. The subscription model provides more flexibility by allowing users to belong to multiple subscriptions and uses custom resource definition \(CRD\)-based configuration for improved GitOps compatibility.

## Subscription-based access control {#_subscription_based_access_control .section}

When multiple teams share large language models, you can use subscriptions to perform the following tasks:

-   Prevent resource exhaustion by enforcing token limits per model
-   Provide different access levels for different user groups
-   Track and allocate costs based on team consumption
-   Control which teams can access high-cost or sensitive models
-   Allow users to belong to multiple subscriptions based on their group memberships

MaaS assigns users to subscriptions based on their OpenShift group membership. When a user belongs to multiple groups with different subscriptions, the system uses the subscription with the highest priority level.

## Subscription properties {#_subscription_properties .section}

MaaS subscriptions are defined as `MaaSSubscription` custom resources in the cluster. Each subscription has the following properties:

Name
:   A unique identifier for the subscription that becomes the Kubernetes resource name.

Description
:   An optional human-readable description shown in the dashboard.

Groups
:   One or more groups whose members can access this subscription. Groups can come from OpenShift Group objects or external OIDC providers. Users can belong to multiple groups and therefore have access to multiple subscriptions.

Priority level
:   A numeric value that determines subscription precedence when creating an API key without specifying a subscription. Higher numbers indicate higher priority, with 0 as the lowest. Priority only applies during API key creation.

Models
:   A list of models that this subscription gives quota for, with configurable token limits for each model.

## Priority levels {#_priority_levels .section}

Priority levels determine which subscription is selected when creating an API key without explicitly specifying a subscription. When a user belongs to multiple groups with different subscriptions, the subscription with the highest priority is selected as the default.

For example, if a user belongs to both the `analytics-team` group with priority 1 and the `production-apps` group with priority 2, creating a key without specifying a subscription selects the `production-apps` subscription because it has the higher priority.

When creating API keys, specifying the subscription explicitly bypasses priority selection.

## Recommendations for priority level {#_recommendations_for_priority_level .section}

Use a consistent priority numbering scheme to make subscription precedence clear and maintainable.

The recommended priority scheme is as follows:

Production workloads: 100
:   Use this priority for customer-facing applications, production APIs, and critical business processes.

Staging and pre-production: 50
:   Use this priority for QA testing, user acceptance testing, and performance testing.

Development and experimentation: 0
:   Use this priority for exploratory data science work, prototype development, and learning. This is the default value.

Personal and sandbox: -10
:   Use this priority for individual experimentation, tutorials, and non-business use.

Here are common use cases:

Separate production and development resources
:   Create a production subscription with priority 100 for stricter quotas billed to production cost centers, and a development subscription with priority 0 for generous quotas billed to R&amp;D. Production applications automatically use the production subscription, while developers must explicitly select the development subscription for testing.

Team-based access with overlapping membership
:   When users belong to multiple teams, assign higher priority to broader access. For example, set "ML Platform Team" to priority 10 for access to all models and "Analytics Team" to priority 5 for analytics-focused models. Users in both teams default to the ML Platform Team subscription.

Cost-tiered model access
:   Create a "Standard Models" subscription with priority 10 for cheaper models with higher quotas, and a "Premium Models" subscription with priority 0 for expensive models with limited quotas. Users consume cheaper resources by default and must explicitly select the premium subscription when needed.

## Configuration guidance {#_configuration_guidance .section}

-   Use incremental priority values with reasonable gaps such as 10, 20, 30 rather than 0, 1000, 10000. This makes it easier to insert intermediate priorities later.
-   Avoid setting all subscriptions to the same priority, which creates unpredictable behavior.
-   Use priority for convenience and defaults, not for access control. Use authorization policies to restrict which users can access which models.

**Token limits**

Tokens are the basic units of text processing in large language models. Token limits control the maximum number of tokens that can be consumed per request or time period for a specific model.

Configure token limits for each model when you create or edit a subscription through the dashboard.

Each model in a subscription can have different token limit configurations, allowing administrators to provide varying levels of access to different models within the same subscription.

## Relationship with authorization policies {#_relationship_with_authorization_policies .section}

Subscriptions and authorization policies work together to control model access in the following ways:

-   **Subscriptions** give groups quota for specific models with token rate limits.
-   **Authorization policies** grant groups access to model endpoints through the API gateway.

Both are required for users to access models through MaaS. A subscription defines quota limits for model usage, while an authorization policy enables API gateway access.

When you create a subscription, you can optionally create a matching authorization policy by selecting the **Create matching authorization policy** checkbox. The authorization policy uses the same groups and models as the subscription, so users can access the models as soon as the subscription is created.

## Additional resources

-   [Manage Models-as-a-Service authorization policies](managing-maas-authorization-policies.md)
