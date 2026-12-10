---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Manage workloads at scale {#managing-workloads-with-kueue}

As a cluster administrator, you can manage AI and machine learning workloads at scale by integrating the Red Hat build of Kueue with Red Hat OpenShift AI. This integration provides capabilities for quota management, resource allocation, and prioritized job scheduling.

!!! important
    Starting with OpenShift AI 2.24, the embedded Kueue component for managing distributed workloads is deprecated. Kueue is now provided through Red Hat build of Kueue, which is installed and managed by the Red Hat build of Kueue Operator. You cannot install both the embedded Kueue and the Red Hat build of Kueue Operator on the same cluster because this creates conflicting controllers that manage the same resources.

    OpenShift AI does not automatically migrate existing workloads. To ensure your workloads continue using queue management after upgrading, cluster administrators must manually migrate from the embedded Kueue to the Red Hat build of Kueue Operator. For more information, see *Migrate to the Red Hat build of Kueue Operator*.

## Additional resources

-   [Migrate to the Red Hat build of Kueue Operator](migrating-to-the-rhbok-operator.md)
