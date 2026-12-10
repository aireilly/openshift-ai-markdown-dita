---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Roles and responsibilities {#roles-and-responsibilities}

Identify which of the three roles performs each step: enroll sites, publish model deployments, onboard organizations, grant user access, and observe usage.

Model access across clusters is governed by three roles. A role is a set of responsibilities, not a person or a team.

A large provider might divide the provider role across a platform team, a serving team, and an operations team. An organization might divide the organization admin role between an identity team and a service owner. What matters is that each step has an owner, not who sits in the chair.

The provider owns the grid and everything the organization cannot reach: the sites, the model deployments, the subscriptions, and the identity federation. The organization admin owns who inside the organization can use the subscribed models. The organization user consumes them.

**Responsibilities by role**

| Role | Enroll sites | Publish model deployments | Onboard organizations | Grant user access | Observe usage |
|---|---|---|---|---|---|
| **Provider** | Selects a supported `ai-grid` Profile and an AI Gateway Operator version that includes grid support. Enrolls each OpenShift AI cluster as a grid site, admits it, and confirms `AIGridReady`. | Opts in the namespace that contains the model service, configures its Gateway, and verifies that the model deployment is published to the intended sites. | Creates the subscription in the provider console and assigns the organization, priority, groups, models, and per-model token limits. Federates the organization's identity provider so that the group names in the subscription resolve to that organization's users. | Does not grant access to individual users. Access follows from the groups named in the subscription. | Reviews fleet health, model performance, and usage across every organization from the provider console. |
| **Organization admin** | Does not configure sites. | Does not publish or deploy models. | Accepts the subscription the provider issues and confirms which of the organization's groups it names. | Maintains group membership in the organization's identity provider or broker so the subscribed groups match the users who should have access. Reviews subscriptions, groups, models, and token limits in the **Model Access** view. Reviews or revokes user API keys for the subscriptions they administer. | Reviews usage scoped to the organization in the observability dashboard. |
| **Organization user** | Does not configure sites. | Does not publish or deploy models. | Signs in to the MaaS Portal through the organization's single sign-on flow. | Creates a personal API key and uses it with the entry endpoint. | Discovers the models available to their groups and reviews their own usage. |

Two boundaries cause most misrouted requests. The provider never manages individual users inside an organization; the organization admin never changes a subscription or its limits. A request that fails at either boundary looks the same to the application, so the troubleshooting topics start by identifying which boundary is at fault.
