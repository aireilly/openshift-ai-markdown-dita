---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Application access and destination authentication boundaries {#ai-grid-access-and-destination-authentication}

Separate the credential an application uses from the credentials the grid uses to reach a site.

Two different credentials are in play, held by two different parties, and confusing them is the most common cause of a request that authenticates and then fails.

The application credential
:   One credential per application, issued to an organization user, used at the entry endpoint. The application never holds a site credential, never learns which site served the request, and does not select a destination. Changing which site serves a request does not change the application's credential.

The destination credential
:   Held by the grid, configured by the provider in the serving Gateway annotation, and used to authenticate to the site that serves the request. The application does not supply it. Credential setup, permissions, and rotation follow the guidance for your release.

MaaS authorizes the request at the entry endpoint; destination authentication happens afterward, at the site. A request can therefore pass authorization and still fail, which is why the troubleshooting topics check the two separately.

The default gateway endpoint reports status only and is not an inference endpoint. The provider configures the entry endpoint separately from publication, and the endpoint addresses the logical model rather than a particular site.

!!! note
    Publication and site labels do not enforce geographic routing or data residency. Geographic policy is applied when the request is routed, and a destination outside the permitted zone is not eligible regardless of its labels.

Group membership follows the organization's identity provider or broker, as described in Organization identity and access boundaries in Related information.

## Additional resources

-   [Organization identity and access boundaries](ai-grid-provider-identity-onboarding-boundary.md)
-   [Roles and responsibilities](ai-grid-governance-overview_3-6.md)
