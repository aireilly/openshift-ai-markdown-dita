---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Behavior and limits {#GUID-c44ee94d-504f-4389-b0dc-898a1c36fdd1}

Reference material for how publication, routing, access, and readiness behave separately, and which limits apply in this release.

Four capabilities behave independently, and each has its own limits. A limit in one is rarely the cause of a symptom in another, which is why the reference topics are separate rather than a single list.

-   **Publication** makes a model deployment available to the sites you name. It does not deploy the model, grant MaaS access, or create an entry endpoint.
-   **Routing** selects an eligible destination for each request, failing over to the next eligible one when the preferred destination breaches a configured threshold.
-   **Access** is decided by MaaS from the subscription, the identity claims, and the authorization policy.
-   **Readiness** is reported per layer. No single status establishes that model access works end to end.

Use these reference topics to look up the boundaries and limits before you change a configuration, and use the troubleshooting topics when a request has already failed.

## Additional resources

-   [Access, routing, and readiness boundaries](ai-grid-status-and-readiness-reference_3-6.md)
-   [Known limits](ai-grid-known-limits_3-6.md)
-   [Model-access symptoms and checks](troubleshoot-ai-grid-model-access.md)
-   [Technology Preview Features Support Scope](https://access.redhat.com/support/offerings/techpreview/)
