---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Gateway requirements for Models-as-a-Service {#maas-gateway-requirements}

Models-as-a-Service \(MaaS\) requires a configured Gateway API infrastructure for routing and securing model endpoints. You must create the required gateway resources and configure TLS before deploying MaaS.

**GatewayClass and Gateway:**

-   You have created a `GatewayClass` resource configured for the OpenShift Gateway Controller \(`openshift.io/gateway-controller/v1`\), or you are using the pre-existing `openshift-default` GatewayClass.
-   You have created a `Gateway` named `maas-default-gateway` in the `openshift-ingress` namespace. The `Gateway` resource must include the following annotations:
    -   `opendatahub.io/managed: "false"` - Prevents the ODH Model Controller from overriding MaaS-managed authorization policies.
    -   `security.opendatahub.io/authorino-tls-bootstrap: "true"` - Enables TLS communication between the `Gateway` and `Authorino`.

To configure `GatewayClass`, `Gateway`, and Authorino by using example manifests and scripts, see [Platform configuration](https://rh-aiservices-bu.github.io/rhoai-maas-guide/modules/main/02-platform-config.html) in the Models-as-a-Service companion guide.

!!! note
    In multitenant deployments, each tenant requires a dedicated Gateway with a unique hostname. The `maas-default-gateway` serves only the default tenant. Each additional tenant Gateway must include the same required annotations and use the `openshift-default` GatewayClass. For per-tenant Gateway configuration, see [Multi-tenancy prerequisites for Models-as-a-Service](maas-multi-tenancy-prerequisites.md).

## Additional resources

-   [Configure TLS for Models-as-a-Service](configure-tls-for-maas.md)
-   [Models-as-a-Service companion guide](https://rh-aiservices-bu.github.io/rhoai-maas-guide/modules/main/index.html)
-   [Enabling the Gateway API](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/ingress_and_load_balancing/configuring-ingress-cluster-traffic#nw-ingress-gateway-api-enable_ingress-gateway-api)
