---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# OpenID Connect authentication for Feature Store {#oidc-authentication-for-feature-store}

You can use external OpenID Connect \(OIDC\) providers, such as Keycloak, for centralized identity management in Red Hat OpenShift AI’s Feature Store.

Feature Store extracts user attributes from OIDC tokens, including groups and namespaces, to automatically enforce access policies. You can use the following native Feast role-based access control \(RBAC\) policies with OIDC tokens:

-   Group-based policy
-   Namespace-based policy
-   Combined group and namespace policy
