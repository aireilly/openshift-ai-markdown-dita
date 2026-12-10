---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Known limits {#ai-grid-known-limits}

Review the limits in this release for identity and access, publication and sites, and monitoring and usage.

## Identity and access {.section}

-   Organization identity and subscription workflows depend on the configuration the deployment supports.
-   OpenShift AI 3.6 does not provide self-service organization sign-up, and it does not deploy or federate customer-managed identity brokers. The customer operates the broker and the provider federates it.
-   Each user belongs to one organization at a time.
-   Group membership is managed in the organization's identity provider or broker. The Model Access view is read-only and does not list group members.
-   Consult the OpenShift AI security and compliance documentation for the supported Federal Information Processing Standards \(FIPS\) configuration in your release. Cross-cluster connections in this release use a TLS provider that is not FIPS-validated; FIPS posture for these connections remains an open item.

## Publication and sites {.section}

-   Grid component features and resource-management capabilities depend on the deployed release and the installation profile. The grid is disabled unless the `ai-grid` profile is installed.
-   Model deployment state is tracked per site and does not by itself indicate that the model is reachable by an organization through MaaS.
-   Publication does not verify that deployments on different sites serve the same model and version. Confirming equivalence is the provider's responsibility.
-   Publication verifies that a model deployment is available across sites, but there is no check that its credentials are current or that it is serving. Test the model through the entry endpoint before you announce access.
-   A site's role is fixed when the site joins the grid. The console can fill in a role that has not been recorded, but it does not change a role that is already set. Changing a site's role means replacing the site. See Sites and stable model endpoints.

## Routing and availability {.section}

-   The entry point is a single gateway, which is a potential single point of failure. If the gateway is unavailable, the endpoint is unavailable even when eligible destinations exist. Running more than one gateway behind a shared address is not supported in this release.
-   Destination selection fails over. Candidates are ordered by declared priority and weight, then filtered by health, load, and latency. A request moves to the next eligible destination when the preferred one breaches a configured threshold.
-   Geographic preference participates in the priority and weight ordering. Confirm the exact residency enforcement your deployment applies before you rely on it for a regulatory boundary.
-   A drained destination can receive new requests briefly, until routing state catches up with the drain. Drain, then wait before you remove a site.

## Monitoring and usage {.section}

-   `AIGridReady` reports grid component readiness only. Check organization access and local serving diagnostics separately to confirm that users can send inference requests.
-   The provider **Usage** dashboard shows best-effort token usage by organization. Usage logs are not billing-grade and are not an authoritative chargeback record.
-   Hub dashboards show metrics at the hub collection interval, which is five minutes in the default configuration. A panel shows no data until a site reports and does not estimate missing values.
-   GPU utilization panels require the NVIDIA GPU Operator with the NVIDIA Data Center GPU Manager \(DCGM\) exporter on GPU-equipped sites. OpenShift AI does not install or manage the NVIDIA GPU Operator.
-   Cross-cluster traces and logs are not available in this release. Use each site's observability tools for traces and application logs.
-   Organization-scoped and user-scoped usage views show only records that carry the matching organization or user identity. Records without that identity remain in the usage-log store but are excluded from those views.
-   A user who is not a member of an organization can call models through group access, but the usage dashboards show no data for that user, and the user is not counted in organization totals. Add the account to the organization in the identity provider.
-   In a single-cluster deployment, usage dashboards can show data for both OpenShift accounts and organization single sign-on accounts. On a grid site, usage is read from the hub through the MaaS API, and only an account with an organization identity can read usage. A local OpenShift account can call models on a grid site but cannot read token usage.
-   In the OpenShift AI dashboard, the all-users **Usage** view is available only to cluster administrators. Other users, including the OpenShift AI administrator role, see **My Usage** only.
-   The hub retains usage logs for a limited period, 30 days in the default configuration.

## Additional resources

-   [Roles and responsibilities](ai-grid-governance-overview_3-6.md)
-   [Onboard organizations and govern model access](onboard-organizations-and-govern-model-access.md)
-   [Enroll a site into the grid](publish-serving-sites-as-ai-grid-providers.md)
-   [Sites and stable model endpoints](connect-serving-sites-to-a-stable-model-endpoint.md)
-   [Technology Preview Features Support Scope](https://access.redhat.com/support/offerings/techpreview/)
