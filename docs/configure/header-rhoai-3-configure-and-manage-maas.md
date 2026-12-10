---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Control model access within a cluster with MaaS {#header-rhoai-3-configure-and-manage-maas}

Configure and manage access to the models that an OpenShift AI cluster serves by using Models-as-a-Service \(MaaS\).

In Red Hat OpenShift AI, Models-as-a-Service \(MaaS\) provides subscription-based governance for large language model \(LLM\) serving across your organization. This platform helps you manage resource consumption and governance challenges when you serve models to a large user base.

This guide covers access to the models that one cluster serves. If the same models must be reachable from several clusters through one entry endpoint, or you are not sure which access model applies to your deployment, see [Choose how to control model access](choose-how-to-govern-model-access.md) first.

!!! note
    In OpenShift AI 3.4, MaaS uses a subscription-based model for quota management. This replaces the tier-based model used in OpenShift AI 3.3. Subscriptions provide enhanced flexibility and are managed through custom resources instead of ConfigMaps.

As an administrator, you can use this subscription-based system to expose models through managed API endpoints. With this structure, you can enforce different consumption policies for different user groups and deliver AI models as shared resources with appropriate access levels.

The Models-as-a-Service platform acts as a governance layer between users and model serving infrastructure. You can enforce centralized policies without modifying the underlying model serving components.

Models-as-a-Service provides the following capabilities:

Subscription-based quota management
:   Define multiple subscriptions that grant specific groups quota for models with configurable token limits. Users can belong to multiple subscriptions, with priority levels determining which subscription is used when multiple options are available.

Self-service API key management
:   Users can create, list, and revoke their own API keys for model access. Administrators can also provision and manage API keys on behalf of users. API keys can be permanent or configured with custom expiration times, and individual keys can be revoked without affecting other keys for the same user.

OpenAI API compatibility
:   Call models by using the standard OpenAI `/v1/chat/completions` endpoint with the model name in the request body. This enables drop-in compatibility with OpenAI-compatible SDKs and clients such as the Python `openai` library, LangChain, and LlamaIndex without requiring custom URL paths. Legacy path-based routing is also supported for backwards compatibility.

Multi-runtime support
:   Expose models served with llm-d or vLLM runtimes through MaaS governance. You can apply consistent governance across different serving infrastructures. vLLM runtime support is a Technology Preview feature in Red Hat OpenShift AI.

Policy and quota management
:   Enforce token limit policies to prevent resource exhaustion.

Usage tracking and observability
:   Monitor subscription-level token consumption, request counts, and rate-limit violations through the MaaS observability dashboard. Track consumption metrics for cost allocation and billing. Export usage data in CSV format for cost attribution and showback reporting to finance teams. The MaaS observability dashboard is a Technology Preview feature in Red Hat OpenShift AI.

External models
:   Route inference requests to models hosted by external cloud providers such as AWS Bedrock, Azure OpenAI, or Google Vertex AI through the same MaaS gateway used for locally deployed models. External models is a Technology Preview feature in Red Hat OpenShift AI.

Multi-provider API passthrough
:   Route requests in native provider API formats such as the Anthropic Messages API or the OpenAI Responses API without format translation, preserving provider-specific features such as prompt caching and extended thinking. AI coding tools can connect to a single MaaS gateway URL and switch between models mid-session by using body-based model routing. Multi-provider API passthrough is a Technology Preview feature in Red Hat OpenShift AI.

Multi-tenancy
:   Provision isolated tenants for Models-as-a-Service where each tenant receives a dedicated gateway, identity realm, namespace, and API infrastructure. Multi-tenancy is a Technology Preview feature in Red Hat OpenShift AI.

External OpenID Connect \(OIDC\) authentication
:   Integrate with external OIDC identity providers for user authentication to provide enterprise-wide access without requiring OpenShift user accounts.

The following table summarizes when MaaS is the right choice and when standard model serving is sufficient.

**When to use MaaS compared to standard model serving**

<table>
<thead>
<tr><th>MaaS</th><th>Standard model serving</th></tr>
</thead>
<tbody>
<tr><td><p>Centralized governance across multiple teams or projects is required.</p></td><td><p>You are deploying models for single-team or single-user use cases.</p></td></tr>
<tr><td><p>You need token limit enforcement and usage tracking for cost control.</p></td><td><p>You are prototyping or developing models in a single-user environment where additional governance is unnecessary.</p></td></tr>
<tr><td><p>You prefer declarative configuration management via GitOps.</p></td><td><p>Simplified deployment is preferred over centralized control.</p></td></tr>
</tbody>
</table>

MaaS administration is divided into initial configuration and ongoing management, with distinct responsibilities for cluster administrators and OpenShift AI administrators.

**MaaS administrator responsibilities**

<table>
<thead>
<tr><th>Phase</th><th>Cluster administrators</th><th>OpenShift AI administrators</th></tr>
</thead>
<tbody>
<tr><td><p>Initial configuration</p></td><td><ul><li><p>Enable MaaS in the OpenShift AI operator</p></li><li><p>Configure the underlying cluster infrastructure to support model serving</p></li></ul></td><td><ul><li><p>Define the initial governance structure by creating subscriptions and authorization policies</p></li><li><p>Assign users to groups</p></li><li><p>Configure model quota and token limits for each subscription</p></li><li><p>Validate that users can successfully access models through MaaS</p></li></ul></td></tr>
<tr><td><p>Ongoing operations</p></td><td><ul><li><p>Scale MaaS components to handle increased load</p></li><li><p>Apply software updates</p></li><li><p>Troubleshoot infrastructure performance issues</p></li></ul></td><td><ul><li><p>Monitor usage metrics to track costs</p></li><li><p>Adjust subscription configurations and user group assignments</p></li><li><p>Modify token limits based on demand patterns</p></li><li><p>Manage API keys for external consumers or assist users with key lifecycle management</p></li><li><p>Troubleshoot authentication and authorization issues</p></li></ul></td></tr>
</tbody>
</table>
