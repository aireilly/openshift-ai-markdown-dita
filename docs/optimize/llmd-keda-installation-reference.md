---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# KEDA installation reference {#llmd-keda-installation-reference}

Reference for KEDA installation methods, RBAC requirements, and the `KedaController` custom resource used to deploy KEDA on OpenShift.

## Installation methods {#installation-methods .section}

| Method | Description | Recommended for |
|---|---|---|
| OperatorHub \(Custom Metrics Autoscaler\) | Installation through the web console or the CLI \(OLM `Subscription`\) | Most OpenShift clusters \(supported\) |
| GitOps | Declarative `Subscription` and `KedaController` manifests | Clusters that are managed through GitOps |
| Upstream KEDA Helm chart or community Operator | Upstream distribution | Not recommended on OpenShift. This method is not supported by Red Hat and is not managed by OLM. |

For every installation method, you must also create a `KedaController` resource after the Operator is installed.

## Version compatibility {#version-compatibility .section}

Use a Custom Metrics Autoscaler Operator version that is supported on your OpenShift Container Platform version. The Custom Metrics Autoscaler Operator is the Red Hat distribution of upstream KEDA 2.x, and its version corresponds to the upstream KEDA version that it includes.

## Namespace conventions {#namespace-conventions .section}

-   The Custom Metrics Autoscaler Operator must be installed in the `openshift-keda` namespace.
-   The installation namespace does not restrict the namespaces that KEDA manages. The `KedaController.spec.watchNamespace` field determines the managed namespaces. An empty value includes all namespaces.

## Resource requirements {#resource-requirements .section}

The resource consumption of the KEDA components is small compared with LLM workloads. Resource consumption increases with the number of `ScaledObject` resources, the number of triggers per resource, and the polling frequency. You can configure resource requests and limits for the KEDA operator, the metrics API server, and the admission webhook in the `KedaController` specification.

## RBAC {#rbac .section}

| Activity | Required permission |
|---|---|
| Install the Operator and create the `KedaController` resource | `cluster-admin` |
| KEDA runtime operations | Managed by the Operator. Includes managing HPAs, reading the scale subresource of target workloads, and reading the secrets that `TriggerAuthentication` resources reference. |
| Configure autoscaling on an `LLMInferenceService` resource | Permission to create and update `LLMInferenceService` resources in the namespace. The KServe controller creates the `ScaledObject` resource. |
| Create the `inference-prometheus-auth` authentication resources | None. The odh-model-controller creates these resources. |
| Create an additional `TriggerAuthentication` resource for custom authentication | Permission to create `TriggerAuthentication` resources and secrets in the namespace |

## Additional resources

-   [Custom Metrics Autoscaler Operator documentation \(OpenShift Container Platform\)](https://docs.redhat.com/en/documentation/openshift_container_platform/latest/html/nodes/automatically-scaling-pods-with-the-custom-metrics-autoscaler-operator)
-   [Upstream KEDA documentation](https://keda.sh/docs/)
