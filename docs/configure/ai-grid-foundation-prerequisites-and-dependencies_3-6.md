---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Requirements for enrolling a site {#ai-grid-foundation-prerequisites-and-dependencies}

Confirm the network, identity, and service conditions required before a cluster can join an AI grid.

A cluster joins an AI grid by installing the grid profile and enrolling the cluster as a site. Check the conditions in this topic first: several of them cannot be fixed after enrollment, and a chart version on its own is not sufficient.

## Profile and operator version {#profile .section}

The grid is disabled by default. To enable it, select the optional `ai-grid` profile during installation. The profile enables the AI Gateway and the grid components, and it requires an AI Gateway Operator version that includes `aiGrid` support.

The AI Gateway Operator installs and manages the grid components and their custom resource definitions \(CRDs\). Do not install a separate grid operator; a second operator conflicts with the managed one.

## Network requirements {#network .section}

Peer sites communicate directly, so connectivity is a prerequisite rather than something enrollment can work around.

-   Grid membership uses SWIM gossip, which requires UDP connectivity between every pair of sites. Plan for a load balancer and the matching firewall or network policy rules. OpenShift Routes cannot carry UDP, so route-based exposure will not carry this traffic.
-   Each site advertises addresses to its peers, so those addresses must be reachable from every peer site. A site that cannot reach a peer cannot route to it.
-   Site-to-site connections authenticate with mutual TLS using the site identity established at enrollment. Unverified cross-cluster connections are not supported.

## Enrollment identity and ordering {#identity-and-enrollment .section}

Enrollment establishes the site's identity in the grid; it is not a registration step you can retrofit. The grid needs:

-   One enrollment authority and its CA for the grid, with its own database. This database is separate from the MaaS key store.
-   Site identity material for each cluster: the CA bundle the site trusts and the grid CA bundle it presents.
-   An invite secret for each site, delivered to that site securely.

Follow the order: bring up the hub, create the invites, deliver them to each site, then let enrollment complete. Applying the same configuration again preserves the site's existing identity rather than replacing it.

## Enrollment and cluster inventory {#enrollment-components .section}

Site enrollment uses the grid enrollment service and its own database. This is separate from the cluster inventory that Red Hat Advanced Cluster Management maintains and that the provider console displays. A cluster appearing in ACM inventory is not enrolled as a site, and ACM is optional: enrollment does not depend on it, and routing and drain continue to work without it.

If your deployment uses an externally managed enrollment service instead, follow the enrollment guidance for that service for your release.

## GitOps and site discovery {#gitops .section}

OpenShift AI creates a `GridSite` resource for each peer site it discovers. If you manage the cluster with GitOps, configure it so that it does not delete those discovered resources; a pruning or self-healing policy that removes them drops the site from the grid. Authored `GridNetwork` configuration and the discovered peer sites have different owners, so exclude the discovered ones from pruning.

## Cluster conditions {#site-conditions .section}

-   GPU capacity on the cluster is sized for the models the site will serve.
-   An AI Gateway Operator version that includes `aiGrid` support is installed.
-   You have the credential and permission guidance for the model-client service account and token Secret for your release. This credential is separate from the site identity described above; it is what the grid uses to reach a model, not what identifies the site.

## Readiness {#readiness .section}

After the profile is installed, the grid reports readiness through the `AIGridReady` condition. `AIGridReady` reports grid component readiness only. It does not report whether a model is published, whether an organization is entitled to a model, or whether a model is serving traffic.

If the condition does not become ready, see Troubleshoot grid and publication failures in Related information.

## Additional resources

-   [Troubleshoot grid and publication failures](ai-grid-foundation-and-enrollment-failures_3-6.md)
-   [Sites and stable model endpoints](connect-serving-sites-to-a-stable-model-endpoint.md)
-   [Technology Preview Features Support Scope](https://access.redhat.com/support/offerings/techpreview/)
