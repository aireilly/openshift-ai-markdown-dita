---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Troubleshoot model access {#GUID-7e07c5b0-c127-4cdb-b25e-c6783e5669cd}

Start with the console monitoring views, then use the symptom-based and layer-based troubleshooting topics to isolate where a request failed.

A request crosses four layers before it reaches a model: grid readiness, publication, authorization, and serving. The console tells you which layers are reporting; the troubleshooting topics tell you how to test the layer that is not.

In the provider console, **Monitoring** provides the **Cluster**, **Models**, and **Usage** views. The utility view for a failure is **Cluster**. Gateways reporting, backends unreachable, and candidates without a route tell you whether the failure is in the grid or further down the path. The **Usage** view has filters for cluster, organization, user, subscription, model, and API key, plus **View by** and time-period selectors.

Console dashboards report aggregate state. They do not confirm that a specific request succeeded, and they do not report local inference health. For those, use the site's own MaaS, OpenShift, and model-serving tools.

-   **Not sure where to start?** Classify the symptom first. See Model-access symptoms and checks.
-   **A model deployment is missing from the grid, or a request returns unavailable before it reaches a model?** See Troubleshoot grid and publication failures.
-   **The model is listed but access is denied, or the request authenticates and then fails?** See Troubleshoot authentication and entitlement failures.

## Additional resources

-   [Model-access symptoms and checks](troubleshoot-ai-grid-model-access.md)
-   [Troubleshoot grid and publication failures](ai-grid-foundation-and-enrollment-failures_3-6.md)
-   [Troubleshoot authentication and entitlement failures](ai-grid-authentication-and-entitlement-failures_3-6.md)
