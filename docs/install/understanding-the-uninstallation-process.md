---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Understanding the uninstallation process {#understanding-the-uninstallation-process}

Uninstalling OpenShift AI removes Operator-managed resources while preserving projects, custom resources, and custom resource definitions created by users.

Installing Red Hat OpenShift AI created several custom resource instances on your OpenShift cluster for various components of OpenShift AI. After installation, users likely created several additional resources while using OpenShift AI.

**What is deleted**

Uninstalling OpenShift AI removes the following resources from your OpenShift cluster:

-   `DataScienceCluster` custom resource instance and the custom resource instances it created for each component
-   `DSCInitialization` custom resource instance
-   `Auth` custom resource instance created during or after installation
-   `FeatureTracker` custom resource instances created during or after installation
-   `ServiceMesh` custom resource instance created by the Operator during or after installation
-   `KNativeServing` custom resource instance created by the Operator during or after installation
-   `redhat-ods-applications`, `redhat-ods-monitoring`, and `rhods-notebooks` namespaces created by the Operator
-   Workloads in the `rhods-notebooks` namespace
-   `Subscription`, `ClusterServiceVersion`, and `InstallPlan` objects
-   `KfDef` object \(version 1 Operator only\)

**What might remain**

Uninstalling OpenShift AI retains the following resources in your OpenShift cluster:

-   Projects created by users
-   Custom resource instances created by users
-   Custom resource definitions \(CRDs\) created by users or by the Operator

While these resources might still remain in your OpenShift cluster, they are not functional. After uninstalling, Red Hat recommends that you review the projects and custom resources in your OpenShift cluster and delete anything no longer in use to prevent potential issues, such as pipelines that cannot run, notebooks that cannot be undeployed, or models that cannot be undeployed.

## Additional resources

-   [Operator Lifecycle Manager \(OLM\) uninstall documentation](https://olm.operatorframework.io/docs/tasks/uninstall-operator/)
