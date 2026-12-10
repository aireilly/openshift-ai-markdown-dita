---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Centralized authentication service for external OIDC providers {#about-centralized-auth-oidc}

The centralized authentication service routes ingress traffic for all services behind a single domain, providing the following advanced capabilities:

-   Centralized authentication: A single authentication service requiring only one client ID and secret from the external OIDC Identity Provider \(IDP\).
-   Simplified backend services: Backend services assume all incoming traffic is authenticated and contains necessary user headers.
-   Authorization handling: Services still handle authorization at the service or pod level using sidecars like `kube-rbac-proxy`.
-   Encrypted Communication: Traffic from the gateway to the backend services is fully encrypted with Transport Layer Security \(TLS\).

## Authentication methods for the centralized authentication service {#_authentication_methods_for_the_centralized_authentication_service .section}

The centralized authentication service supports two primary authentication methods to accommodate different access requirements:

-   **User authentication via OIDC**: Used for interactive browser-based access. When a user navigates to a protected service, the Gateway redirects the request to the configured external OIDC provider for login.
-   **Service account token authentication**: Used for programmatic access, automated workflows, and CLI tools. The Gateway validates Kubernetes service account bearer tokens against the cluster’s API server.

The centralized authentication service is based on Gateway API support available in OpenShift \(OCP\) 4.19.9 or later.

For more information on supported OpenID Connect \(OIDC\) identity providers, see the OpenShift documentation on *Direct authentication identity providers*.

## Additional resources

-   [Direct authentication identity providers](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/authentication_and_authorization/external-auth#external-auth-providers_external-auth)
