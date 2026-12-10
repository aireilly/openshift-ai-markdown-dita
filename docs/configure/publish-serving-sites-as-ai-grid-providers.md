---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Enroll a site into the grid {#publish-serving-sites-as-ai-grid-providers}

Admit an OpenShift AI cluster to an AI grid and confirm that the grid reports it as ready.

## Prerequisites

Complete the requirements in [Requirements for enrolling a site](ai-grid-foundation-prerequisites-and-dependencies_3-6.md). In particular, confirm that the `ai-grid` profile is installed and that the AI Gateway Operator version includes `aiGrid` support.

## About this task

Enrollment and publication are separate operations. Enrollment establishes the site's identity in the grid and makes the site addressable; it does not publish a model deployment and does not create an entry endpoint.

If your deployment uses an externally managed enrollment service, follow the enrollment guidance for that service for your release instead of the steps below.

## Procedure

1.  Check the `AIGridReady` condition on the cluster to confirm that the grid components are ready.

2.  Add the cluster as a site by using the Grid Enrollment service.

    Enrollment uses an invitation to authorize the site to request admission. An invitation applies to one site. Confirm that the invitation names the site you intend to enroll.

3.  Admit the site and confirm that it appears in the grid.

4.  Confirm that the site is reachable from its peer sites.

    Sites advertise addresses to their peers. If a peer cannot reach the advertised address, requests cannot be routed to the site even though it is enrolled.


## Verification

The cluster participates in the grid as a site. It can now receive published model deployments, and requests can be routed to it once a model is published.

Enrollment does not configure Models-as-a-Service \(MaaS\) access and does not create an entry endpoint. A cluster that appears in Red Hat Advanced Cluster Management cluster inventory is not necessarily enrolled as a site; the two are separate.

## Next steps

Before you remove a site from service, use the supported drain workflow so that new requests stop routing to it and in-progress requests complete before cleanup. The model endpoint stays the same for applications and remains available while another eligible destination exists.

## Additional resources

-   [Sites and stable model endpoints](connect-serving-sites-to-a-stable-model-endpoint.md)
-   [Configure a model deployment for publication](configure-serving-deployment-for-ai-grid-publication.md)
-   [Technology Preview Features Support Scope](https://access.redhat.com/support/offerings/techpreview/)
