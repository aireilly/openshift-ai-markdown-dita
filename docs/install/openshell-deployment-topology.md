---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# OpenShell deployment topology {#GUID-b06251ac-bb65-4266-93cd-605c3188d81e}

Plan where to deploy the OpenShell gateway and standalone dashboard and how they connect to the identity provider and sandbox workloads.

For a connected deployment, plan for one OpenShell gateway and one standalone dashboard in an OpenShift namespace. The Python installer deploys the gateway and dashboard as separate Helm releases. The OpenShift AI Operator does not manage these releases.

-   The gateway handles CLI requests and uses the Kubernetes compute driver to manage sandboxes.
-   The standalone dashboard provides browser access to OpenShell. Users sign in through the configured OpenID Connect \(OIDC\) identity provider.
-   The Red Hat build of Agent Sandbox Operator provisions sandbox workloads. Install it before you deploy OpenShell.

Plan the gateway and dashboard hostnames with your identity administrator. The dashboard hostname must match the callback registered for browser sign-in. The OpenShell CLI connects to the gateway. After verifying the deployment, the OpenShell administrator provides developers with the gateway endpoint, sign-in and certificate-trust instructions, and an assigned workspace.
