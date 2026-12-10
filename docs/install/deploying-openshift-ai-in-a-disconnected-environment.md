---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Deploy OpenShift AI in a disconnected environment {#deploying-openshift-ai-in-a-disconnected-environment}

Install OpenShift AI on a disconnected cluster by mirroring Operator images to a private registry and configuring the required components and user access.

Disconnected clusters are on a restricted network, typically behind a firewall. In this case, clusters cannot access the remote registries where Red Hat provided OperatorHub sources reside.

Installing OpenShift AI in a disconnected environment involves the following high-level tasks:

1.  Confirm that your OpenShift cluster meets all requirements.
2.  Mirror images to a private registry.
3.  Install the Red Hat OpenShift AI Operator.
4.  Install OpenShift AI components.
5.  Complete any additional configuration required for the components you enabled.
6.  Configure user and administrator groups to provide user access to OpenShift AI.
7.  Provide your users with the URL for the OpenShift cluster on which you deployed OpenShift AI.

## Additional resources

-   [Requirements for OpenShift AI](requirements-for-openshift-ai-self-managed.md)
-   [Mirroring images to a private registry for a disconnected installation](mirroring-images-to-a-private-registry-for-a-disconnected-installation.md)
-   [Installing the Red Hat OpenShift AI Operator](installing-the-openshift-ai-operator.md)
-   [Installing and managing Red Hat OpenShift AI components](installing-and-managing-openshift-ai-components.md)
-   [Adding users to OpenShift AI user groups](../configure/adding-users-to-user-groups.md)
-   [Accessing the OpenShift AI dashboard](accessing-the-dashboard.md)
