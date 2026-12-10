---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# TriggerAuthentication resource reference {#llmd-triggerauthentication-resources}

When you configure KEDA autoscaling with a Prometheus trigger, the odh-model-controller automatically creates the following resources in the namespace of the `LLMInferenceService` resource to provide credentials for querying the OpenShift monitoring stack.

## Automatically created resources {#automatically-created-resources .section}

| Resource type | Name | Namespace | Purpose |
|---|---|---|---|
| ServiceAccount | `inference-prometheus-auth` | Same as the `LLMInferenceService` | Identity for Prometheus queries |
| Secret | `inference-prometheus-auth` | Same as the `LLMInferenceService` | Bearer token and CA certificate |
| Role | `inference-prometheus-auth` | Same as the `LLMInferenceService` | Read access to pods and pod metrics |
| RoleBinding | `inference-prometheus-auth` | Same as the `LLMInferenceService` | Binds the service account to the role |
| TriggerAuthentication | `inference-prometheus-auth` | Same as the `LLMInferenceService` | References the token and CA certificate for KEDA |

All resources have the label `odh-model-controller: keda-reconciler`.

## ServiceAccount {#serviceaccount .section}

The service account provides the identity that KEDA uses for Prometheus queries.

```yaml
apiVersion: v1
kind: ServiceAccount
metadata:
  name: inference-prometheus-auth
  namespace: llm-workloads
  labels:
    odh-model-controller: keda-reconciler
```

## Secret {#secret .section}

The secret is of type `kubernetes.io/service-account-token`. Kubernetes populates the `token` and `ca.crt` fields for the service account that is specified in the `kubernetes.io/service-account.name` annotation.

```yaml
apiVersion: v1
kind: Secret
type: kubernetes.io/service-account-token
metadata:
  name: inference-prometheus-auth
  namespace: llm-workloads
  labels:
    odh-model-controller: keda-reconciler
  annotations:
    kubernetes.io/service-account.name: inference-prometheus-auth
data:
  token: <base64-encoded-token>
  ca.crt: <base64-encoded-ca-certificate>
```

-   `token`: The bearer token that KEDA includes in the `Authorization` header of Prometheus queries.
-   `ca.crt`: The CA certificate that KEDA uses to verify the Thanos Querier TLS certificate.

## Role {#role .section}

The role grants the read access that the Thanos Querier tenancy port \(9092\) requires for queries in the namespace.

```yaml
apiVersion: rbac.authorization.k8s.io/v1
kind: Role
metadata:
  name: inference-prometheus-auth
  namespace: llm-workloads
  labels:
    odh-model-controller: keda-reconciler
rules:
- apiGroups: [""]
  resources: ["pods"]
  verbs: ["get"]
- apiGroups: ["metrics.k8s.io"]
  resources: ["pods", "nodes"]
  verbs: ["get", "list", "watch"]
```

## RoleBinding {#rolebinding .section}

The role binding binds the service account to the role in the same namespace.

```yaml
apiVersion: rbac.authorization.k8s.io/v1
kind: RoleBinding
metadata:
  name: inference-prometheus-auth
  namespace: llm-workloads
  labels:
    odh-model-controller: keda-reconciler
roleRef:
  apiGroup: rbac.authorization.k8s.io
  kind: Role
  name: inference-prometheus-auth
subjects:
- kind: ServiceAccount
  name: inference-prometheus-auth
  namespace: llm-workloads
```

## TriggerAuthentication {#triggerauthentication .section}

The `TriggerAuthentication` resource maps the fields of the secret to KEDA authentication parameters.

```yaml
apiVersion: keda.sh/v1alpha1
kind: TriggerAuthentication
metadata:
  name: inference-prometheus-auth
  namespace: llm-workloads
  labels:
    odh-model-controller: keda-reconciler
spec:
  secretTargetRef:
  - parameter: bearerToken
    name: inference-prometheus-auth
    key: token
  - parameter: ca
    name: inference-prometheus-auth
    key: ca.crt
```

-   `bearerToken`: The token that KEDA uses for authentication.
-   `ca`: The CA certificate that KEDA uses for TLS verification.

To use this resource, set `authenticationRef.name` to `inference-prometheus-auth` and `authModes` to `bearer` in each Prometheus trigger.

## Resource lifecycle {#resource-lifecycle .section}

**Creation**
:   The odh-model-controller creates the resources when an `LLMInferenceService` resource in the namespace declares at least one Prometheus trigger in `spec.scaling.keda` or `spec.prefill.scaling.keda`.

**Sharing**
:   The resources are created once for each namespace and are shared by all `LLMInferenceService` and `InferenceService` resources in the namespace that use Prometheus-based KEDA autoscaling. Each of these resources is added as an owner reference on the shared resources.

**Updates**
:   The odh-model-controller restores the expected configuration if the resources are modified. Changes to the triggers in the `LLMInferenceService` specification do not require changes to the authentication resources.

**Deletion**
:   When an `LLMInferenceService` resource is deleted or no longer declares a Prometheus trigger, the odh-model-controller removes its owner reference. The controller deletes the resources when no `LLMInferenceService` or `InferenceService` resource in the namespace requires them.

## Custom authentication {#custom-authentication .section}

The automatically created resources support queries through the Thanos Querier tenancy port \(9092\) in the workload namespace. For other requirements, create a separate `TriggerAuthentication` resource with a different name and reference it in the trigger. Examples include queries that span multiple namespaces through port 9091, or a Prometheus instance other than OpenShift monitoring. Do not modify the `inference-prometheus-auth` resources, because the odh-model-controller restores their expected configuration.

The following example grants cluster-wide query access through port 9091:

```yaml
apiVersion: v1
kind: ServiceAccount
metadata:
  name: custom-prometheus-reader
  namespace: llm-workloads
---
apiVersion: v1
kind: Secret
type: kubernetes.io/service-account-token
metadata:
  name: custom-prometheus-reader
  namespace: llm-workloads
  annotations:
    kubernetes.io/service-account.name: custom-prometheus-reader
---
apiVersion: rbac.authorization.k8s.io/v1
kind: ClusterRoleBinding
metadata:
  name: llm-workloads-custom-prometheus-reader
roleRef:
  apiGroup: rbac.authorization.k8s.io
  kind: ClusterRole
  name: cluster-monitoring-view
subjects:
- kind: ServiceAccount
  name: custom-prometheus-reader
  namespace: llm-workloads
---
apiVersion: keda.sh/v1alpha1
kind: TriggerAuthentication
metadata:
  name: custom-prometheus-auth
  namespace: llm-workloads
spec:
  secretTargetRef:
  - parameter: bearerToken
    name: custom-prometheus-reader
    key: token
  - parameter: ca
    name: custom-prometheus-reader
    key: ca.crt
```

In the trigger, set `serverAddress` to `https://thanos-querier.openshift-monitoring.svc.cluster.local:9091`, remove the `namespace` field, and set `authenticationRef.name` to `custom-prometheus-auth`.

> **Note:** If a namespace contains an `LLMInferenceService` resource with a Prometheus trigger, the odh-model-controller creates the `inference-prometheus-auth` resources in that namespace even if the trigger references a custom `TriggerAuthentication` resource.
