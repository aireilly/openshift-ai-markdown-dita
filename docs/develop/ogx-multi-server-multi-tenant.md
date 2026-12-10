---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Create a multi-server multi-tenant environment {#ogx-multi-server-multi-tenant}

In OpenShift AI, the platform administrator can set up a multi-server multi-tenant environment, enabling tenant admins to manage namespaces for their respective tenant users.

## Prerequisites

-   You have cluster administrator permissions.
-   You have installed the OpenShift CLI \(`oc`\)
-   You have installed the OGX Operator on your OpenShift AI cluster.

## About this task

**Platform admin responsibilities**

-   **Namespace Provisioning:** Create and label tenant namespaces before CR creation.
-   **RBAC:** Create `Roles` and `RoleBindings` per tenant namespace
-   **ResourceQuota/ LimitRange:** Set per-namespace compute and object quotas.
-   **Monitoring:** Monitor tenant resource usage and set alerts for quota pressure.
-   **\(Optional\) Network enforcement:** Enable network isolation requirements.

**Tenant admin responsibilities**

-   **Distribution configuration:** Create and manage `OGXServer` CRs in their namespaces.
-   **Resource limits:** Configure `resources.requests`, `resources.limits`, and `maxReplicas` on CRs. The `ResourceQuota` CR provisioned by the platform admin enforces that these configurations stay within their namespace quota.
-   **Secrets:** Create and manage Secrets including, API keys and provider credentials, in their namespace.
-   **Network ingress:** Configure `spec.network.policy.ingress` to allow access from specific users.
-   **Network egress:** Configure `spec.network.policy.egress` to restrict outbound traffic from server pods.

The following procedure displays the necessary CR configurations that the platform admin needs to enable for the tenant admin.

## Procedure

1.  Create a `ClusterRole` custom resource for configuring the platform admin permissions.

    **Example platform admin `ClusterRole` CR**

    ```yaml
    apiVersion: rbac.authorization.k8s.io/v1
    kind: ClusterRole
    metadata:
      name: ogx-platform-admin
    rules:
    - apiGroups: ["ogx.io"]
      resources: ["ogxservers"]
      verbs: ["get", "list", "watch", "create", "update", "patch", "delete"]
    - apiGroups: [""]
      resources: ["namespaces"]
      verbs: ["get", "list", "watch", "create"]
    - apiGroups: ["rbac.authorization.k8s.io"]
      resources: ["roles", "rolebindings"]
      verbs: ["get", "list", "watch", "create", "update", "patch"]
    ```

2.  Grant the tenant admin permissions to manage CR in their namespace with the following example `Role` configurations:

    ```yaml
    apiVersion: rbac.authorization.k8s.io/v1
    kind: Role
    metadata:
      name: ogx-tenant-admin
      namespace: tenant-a
    rules:
    - apiGroups: ["ogx.io"]
      resources: ["ogxservers"]
      verbs: ["get", "list", "watch", "create", "update", "patch", "delete"]
    - apiGroups: [""]
      resources: ["secrets", "configmaps"]
      verbs: ["get", "list", "watch", "create", "update", "patch", "delete"]
    ---
    apiVersion: rbac.authorization.k8s.io/v1
    kind: RoleBinding
    metadata:
      name: ogx-tenant-admin
      namespace: tenant-a
    subjects:
    - kind: Group
      name: tenant-a-admins
      apiGroup: rbac.authorization.k8s.io
    roleRef:
      kind: Role
      name: ogx-tenant-admin
      apiGroup: rbac.authorization.k8s.io
    ```

3.  Enable `ResourceQuota` CR using the following configurations as an example:

    ```yaml
    apiVersion: v1
    kind: ResourceQuota
    metadata:
      name: ogx-tenant-quota
      namespace: tenant-a
    spec:
      hard:
        requests.cpu: "8"
        requests.memory: 32Gi
        limits.cpu: "16"
        limits.memory: 64Gi
        pods: "10"
    ```

4.  Enable preferred `NetworkPolicy` CR configurations:

    -   Allow specific namespace

        ```yaml
        spec:
          network:
            policy:
              ingress:
              - from:
                - namespaceSelector:
                    matchLabels:
                      kubernetes.io/metadata.name: frontend-ns
                ports:
                - port: 8321
                  protocol: TCP
        ```

    -   Allow namespace by label

        ```yaml
        spec:
          network:
            policy:
              ingress:
              - from:
                - namespaceSelector:
                    matchLabels:
                      tenant: customer-a
                ports:
                - port: 8321
                  protocol: TCP
        ```

    -   Allow specific pods in a namespace

        ```yaml
        spec:
          network:
            policy:
              ingress:
              - from:
                - namespaceSelector:
                    matchLabels:
                      kubernetes.io/metadata.name: frontend-ns
                  podSelector:
                    matchLabels:
                      app: api-gateway
                ports:
                - port: 8321
                  protocol: TCP
        ```

    -   Allow external CIDR

        ```yaml
        spec:
          network:
            policy:
              ingress:
              - from:
                - ipBlock:
                    cidr: 10.0.0.0/8
                    except:
                    - 10.0.1.0/24
                ports:
                - port: 8321
                  protocol: TCP
        ```


## Verification

-   Log in to the cluster as a tenant administrator and verify that you can manage resources in your designated namespace.
