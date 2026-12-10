---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Access models through governed endpoints {#access-models-with-maas}

In Red Hat OpenShift AI, Models-as-a-Service \(MaaS\) provides subscription-based governance for large language model \(LLM\) serving across your organization. This platform helps you manage resource consumption and governance challenges when you serve models to a large user base.

!!! important
    The MaaS Portal is a Technology Preview feature only. Technology Preview features are not supported with Red Hat production service level agreements \(SLAs\) and might not be functionally complete. Red Hat does not recommend using them in production. These features provide early access to upcoming product features, enabling customers to test functionality and provide feedback during the development process.

    For more information about the support scope of Red Hat Technology Preview features, see *Related links.*

You can discover available models, create API keys, and integrate models into your applications using OpenAI-compatible APIs. For external models configured with multi-provider API passthrough, you can also send requests in native provider formats such as the Anthropic Messages API or the OpenAI Responses API.

## Ways to access models {#ways-to-access-models .section}

You can work with governed models from either of the following interfaces:

-   The **OpenShift AI dashboard**, where you can browse model endpoints on the **AI asset endpoints** page and manage your API keys and subscriptions in **Gen AI studio**.
-   The **MaaS Portal**, a web portal for finding model endpoints, managing API keys, reviewing subscriptions, and viewing the dashboards available to your account.

Your administrator provides the MaaS Portal URL and sign-in instructions. The sign-in method and the pages available to you depend on how the portal is configured and on your role.

When model catalogs are federated across connected sites, the portal shows the models available to your account in one catalog, and the platform handles site selection and request routing; you do not select a site. When API key federation is also configured, a key created in the portal can be used with models served by connected sites. These capabilities depend on administrator configuration.

The MaaS Portal shows models and subscriptions assigned to your account. You can manage your own API keys. If tenant-wide key management is enabled for your role, you can also view or revoke keys for other users in your tenant. If a model, subscription, or key is missing, ask your administrator.

The MaaS Portal is for accessing and consuming models. Platform administrators configure model availability and subscriptions outside the portal.

Each task in this section includes the procedure for every interface that you can use to complete it. Open the task that you want to complete, and then follow the procedure for the interface that you use.

## Additional resources

-   [Technology Preview Features Support Scope](https://access.redhat.com/support/offerings/techpreview/)
