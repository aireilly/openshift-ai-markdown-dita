---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# MaaS custom resource workflow {#manage-maas-resources-overview}

To make a model available to your users through Models-as-a-Service \(MaaS\), you can create and apply custom resources by using YAML and OpenShift CLI \(`oc`\) in the following order:

-   Publish a model by creating a `MaaSModelRef` resource that references your deployed inference server.
-   Create a subscription by defining a `MaaSSubscription` resource that assigns groups or users to the published model with token quota.
-   Create an authorization policy by defining a `MaaSAuthPolicy` resource that grants API gateway access to the same groups or users.

## Additional resources

-   [Models-as-a-Service custom resources](models-as-a-service-custom-resources.md)
