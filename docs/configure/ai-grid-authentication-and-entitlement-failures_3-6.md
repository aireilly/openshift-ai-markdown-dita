---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Troubleshoot authentication and entitlement failures {#ai-grid-authentication-and-entitlement-failures}

Separate application authentication, organization identity, subscription entitlement, administrative permission, and site authorization failures.

If authentication succeeds but the request fails, the problem is one of four things: the credential, the organization claim, the subscription, or the authorization policy. Each fails with the same response to the application, so identify the layer before changing anything.

## Application authentication {#application_authentication .section}

Confirm the client uses a current credential and an authentication method supported by the deployment. Use the MaaS identity documentation for any issuer, audience, or token-purpose requirements.

Do not treat identity or administrator headers supplied by an application as proof of identity. The service derives identity from the validated credential and its verified claims, and ignores those headers.

## Organization identity and entitlement {#organization_identity_and_entitlement .section}

Confirm three things in order. The token must carry the expected `org_id`; the token's `groups` include a group the subscription names; and a MaaS authorization policy allows that group to reach that model. Use the MaaS identity and authorization documentation supported by the deployment, and do not infer the organization claim format from grid resources.

If the group is missing from the token, the cause is on the organization side: membership in the identity provider or broker. If the group is present and access is still denied, the cause is on the provider side: the subscription or the authorization policy.

## Administrative and inference access {#administrative_and_inference_access .section}

Check management permission separately from inference authorization. Organization admin access controls MaaS organization resources; it does not by itself authorize an inference request. Verify the subscription and model access policy for the requesting identity, not for the account that administers it.

## Site authorization {#serving-site_authorization .section}

If MaaS accepts a request but serving does not complete, the failure is downstream of entitlement. Publication alone does not create an entry endpoint, so verify the configured routing path separately, then check the model's health at the site that should serve the request. Use the version-specific MaaS and model-serving diagnostics.

## Additional resources

-   [Model-access symptoms and checks](troubleshoot-ai-grid-model-access.md)
-   [Organization identity and access boundaries](ai-grid-provider-identity-onboarding-boundary.md)
