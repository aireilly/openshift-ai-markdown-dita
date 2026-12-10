---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Log in to the OpenShell dashboard as an administrator {#GUID-c0c408e0-74d8-4bd8-b32c-aba49f2b8db4}

Log in to the standalone OpenShell dashboard through your identity provider and verify administrator access.

## Prerequisites

-   The OpenShell gateway and dashboard are deployed. You have the dashboard URL reported by the installer.
-   You have an account that the identity provider maps to the OpenShell administrator role.
-   Your browser can reach the dashboard and the OpenID Connect \(OIDC\) issuer and trusts their HTTPS certificates.

## Procedure

1.  Open the dashboard URL in your browser. If you already have a session with the identity provider under a different account, open the URL in a private browser window.

2.  When the browser redirects you to the identity provider, sign in with the account assigned the OpenShell administrator role.

    After sign-in, the browser returns to the dashboard URL and displays the OpenShell dashboard.
