---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# TriggerAuthentication for OpenShift Prometheus queries {#llmd-triggerauthentication-concepts}

`TriggerAuthentication` resources provide the credentials that KEDA Prometheus triggers use to query the OpenShift monitoring stack.

## Automatic authentication management {#automatic-authentication-management .section}

When you configure KEDA autoscaling with a Prometheus trigger in an `LLMInferenceService` resource, Red Hat OpenShift AI automatically creates the `inference-prometheus-auth` `TriggerAuthentication` resource and its supporting resources in the same namespace. You do not need to create authentication resources manually. In each Prometheus trigger, set `authModes: bearer` and set `authenticationRef.name` to `inference-prometheus-auth`.

## Authentication requirement {#authentication-requirement .section}

The OpenShift monitoring stack exposes Prometheus queries through Thanos Querier. Thanos Querier requires bearer token authentication for all queries to enforce role-based access control.

When KEDA evaluates a Prometheus trigger, it sends a query to Thanos Querier. If the query does not include an authorized bearer token, Thanos Querier rejects the request with `401 Unauthorized` or `403 Forbidden`. KEDA reports the trigger as failed, and the workload is not scaled.

A `TriggerAuthentication` resource provides the bearer token and the CA bundle that KEDA includes in each query. The token belongs to a service account that has read access to metrics in the workload namespace.

## Automatic creation of authentication resources {#automatic-creation-of-authentication-resources .section}

Authentication resources are created automatically as part of configuring autoscaling. When you create or update an `LLMInferenceService` resource that declares at least one trigger of type `prometheus` in `spec.scaling.keda.triggers` or `spec.prefill.scaling.keda.triggers`, the odh-model-controller creates the following resources in the namespace of the `LLMInferenceService` resource. All of the resources are named `inference-prometheus-auth`:

-   **ServiceAccount**: The identity that KEDA uses for Prometheus queries.
-   **Secret**: A secret of type `kubernetes.io/service-account-token` that contains the bearer token and the CA certificate for the service account.
-   **Role**: Grants read access to pods and pod metrics in the namespace.
-   **RoleBinding**: Binds the service account to the role.
-   **TriggerAuthentication**: References the token and CA certificate in the secret.

No manual step is required. The resources are available before KEDA evaluates the trigger, and they are removed automatically when no autoscaled service in the namespace requires them.

## Referencing the TriggerAuthentication resource from a trigger {#referencing-the-triggerauthentication-resource-from-a-trigger .section}

The odh-model-controller does not modify the triggers in the `LLMInferenceService` specification. Each Prometheus trigger that queries OpenShift monitoring must reference the `TriggerAuthentication` resource and use the Thanos Querier tenancy port \(9092\) with the workload namespace:

```yaml
triggers:
- type: prometheus
  metadata:
    serverAddress: https://thanos-querier.openshift-monitoring.svc.cluster.local:9092
    namespace: llm-workloads
    query: sum(llm_d_epp_flow_control_queue_size{inference_pool="granite-chat-inference-pool"})
    threshold: "1"
    authModes: bearer
  authenticationRef:
    name: inference-prometheus-auth
```

-   `serverAddress`: The Thanos Querier tenancy port, which restricts queries to the namespace specified in the `namespace` field.
-   `namespace`: The namespace of the `LLMInferenceService` resource. The automatically created role grants access to this namespace only.
-   `authModes: bearer`: Configures KEDA to send the token as a bearer token.
-   `authenticationRef.name`: The name of the automatically created `TriggerAuthentication` resource.

## Verifying the TriggerAuthentication resource {#verifying-the-triggerauthentication-resource .section}

1.  After you deploy an `LLMInferenceService` resource with a Prometheus trigger, verify that the `TriggerAuthentication` resource exists:

    ```
    $ oc get triggerauthentication inference-prometheus-auth -n <namespace>
    ```

    Example output:

    ```
    NAME                        PODIDENTITY   SECRET                      ENV   VAULTADDRESS
    inference-prometheus-auth                 inference-prometheus-auth
    ```

2.  If the resource does not exist, review the odh-model-controller logs for reconciliation errors:

    ```
    $ oc logs -n redhat-ods-applications deployment/odh-model-controller | grep -i triggerauthentication
    ```

    The `TriggerAuthentication` resource is not created if KEDA is not installed, because the `TriggerAuthentication` CRD is not available. In this case, install the Custom Metrics Autoscaler Operator and create the `KedaController` resource.


## Security considerations {#security-considerations .section}

-   **Least privilege**: The role grants only `get` access to pods and read access to pod and node metrics in the workload namespace. Queries through the tenancy port are restricted to that namespace.
-   **Namespace scope**: All authentication resources are created in the workload namespace. No resources are created in the `openshift-monitoring` namespace.
-   **TLS verification**: The `ca` parameter provides the CA bundle that KEDA uses to verify the Thanos Querier certificate.
-   **Token lifetime**: A token in a secret of type `kubernetes.io/service-account-token` is long-lived and is not rotated automatically. To rotate the token, delete the `inference-prometheus-auth` secret. The odh-model-controller re-creates the secret, Kubernetes issues a new token, and KEDA uses the new token for subsequent queries.
