---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# KEDA prerequisites for autoscaling {#llmd-keda-prerequisites}

KEDA autoscaling for `LLMInferenceService` workloads, including scale-to-zero, requires KEDA. On OpenShift, KEDA is provided by the Custom Metrics Autoscaler Operator. Static allocation does not require KEDA.

## Overview {#overview .section}

Red Hat OpenShift AI does not install KEDA. A cluster administrator must install the Custom Metrics Autoscaler Operator and create a `KedaController` resource before `spec.scaling.keda` can be configured. This approach prevents conflicts with existing KEDA installations and gives administrators control over the autoscaling infrastructure.

If KEDA is not installed, the `ScaledObject` custom resource definition \(CRD\) is not available. The controller cannot create the `ScaledObject` resource, and the workload is not autoscaled.

## KEDA components and resources {#keda-components-and-resources .section}

**`ScaledObject` CRD**
:   Defines the scaling configuration, including the target workload, replica limits, triggers, polling interval, and cooldown period. The KServe controller creates a `ScaledObject` resource from the `spec.scaling` configuration of each workload.

**KEDA operator**
:   Watches `ScaledObject` resources. The operator manages activation, which is scaling between zero \(or `idleReplicaCount`\) and `minReplicas`. It also creates and manages the HPA that scales the workload between `minReplicas` and `maxReplicas`.

**Metrics API server**
:   Exposes trigger metrics through the Kubernetes external metrics API, from which the HPA reads them.

**Admission webhooks**
:   Validate `ScaledObject` and `TriggerAuthentication` resources when they are created or updated.

**`TriggerAuthentication` and `ClusterTriggerAuthentication` CRDs**
:   Store or reference the credentials that triggers use to query authenticated metric sources.

## Installed pods {#installed-pods .section}

After the operator is installed and the `KedaController` resource is created, the following pods run in the `openshift-keda` namespace:

-   `custom-metrics-autoscaler-operator`: Manages the KEDA installation.
-   `keda-operator`: Reconciles `ScaledObject` resources and manages the HPAs.
-   `keda-metrics-apiserver`: Exposes external metrics to the HPA.
-   `keda-admission`: Runs the admission webhooks.

The `keda-operator`, `keda-metrics-apiserver`, and `keda-admission` pods are created only after the `KedaController` resource exists.

## Requirements {#requirements .section}

-   Cluster administrator access to install Operators from OperatorHub \(Operator Lifecycle Manager\)
-   An OpenShift Container Platform version that is supported by your Red Hat OpenShift AI release
-   No other KEDA installation on the cluster, such as the community KEDA Operator or an upstream Helm installation. A cluster supports only one KEDA installation, because only one external metrics API server can be registered.

## RBAC considerations {#rbac-considerations .section}

Installing the Operator requires the `cluster-admin` role, because the Operator creates cluster-scoped CRDs and registers an aggregated API service.

Users who configure autoscaling require permission to create and update `LLMInferenceService` resources in their namespace. Users do not create `ScaledObject` resources directly, because the KServe controller creates them. The odh-model-controller creates the `TriggerAuthentication` resources for Prometheus triggers. Users who create additional `TriggerAuthentication` resources for custom authentication require permission to create those resources and any secrets that they reference.

## Reasons that OpenShift AI does not install KEDA {#reasons-that-openshift-ai-does-not-install-keda .section}

Many clusters already run KEDA for other workloads. Automatic installation could result in duplicate Operators, version conflicts, or conflicting external metrics API registrations. Manual installation enables administrators to coordinate KEDA with their existing infrastructure and to select the installation and update method.
