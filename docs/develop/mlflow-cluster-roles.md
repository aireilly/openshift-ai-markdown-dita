---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Aggregate cluster roles {#reference-aggregate-cluster-roles}

MLflow uses aggregate cluster roles to control access to MLflow resources in Red Hat OpenShift AI. These roles determine which MLflow operations a user can perform based on their existing role bindings.

!!! important
    Standard bindings for `view`, `edit`, and `admin` roles do not grant identical access to all MLflow resources. While `mlflow` resources are cluster-scoped, `mlflowconfig` resources are namespace-scoped. Effective access depends on whether permissions are granted at the cluster level or the namespace level.

The `mlflow-operator-mlflow-view``ClusterRole` aggregates into the standard OpenShift AI `view`, `edit`, and `admin` roles. User access depends on the scope of the binding set at the cluster level.

This role grants read-only access to the following MLflow resources:

-   `get`, `list`, and `watch` permissions for the `mlflow` and `mlflowconfigs` Custom Resource Definitions \(CRDs\)
-   `get` and `list` permissions for MLflow pseudo-resources, such as `datasets`, `experiments`, and `registeredmodels`
-   `get` permissions for MLflow status

The `mlflow-operator-mlflow-edit``ClusterRole` aggregates into the standard OpenShift AI `edit` and `admin` roles. User access depends on the scope of the binding set at the cluster level.

This role grants write access to the following MLflow resources:

-   `create`, `read`, `update`, and `delete` permissions for the `mlflow` CRD
-   `create`, `delete`, `patch`, and `update` permissions for the `mlflowconfigs` CRD
-   `create`, `update`, and `delete` permissions for MLflow pseudo-resources
-   `update` permissions for `finalizers`

!!! note
    The `mlflow-operator-mlflow-edit``ClusterRole` does not grant read permissions. If you bind this role directly to a user or group, you must also bind `mlflow-operator-mlflow-view` to grant the read access required for normal MLflow operations.

The `mlflow-operator-mlflow-integration``ClusterRole` grants service accounts data-plane access to MLflow without requiring full edit or delete privileges. When you bind this role with a `RoleBinding`, it provides namespace-scoped access. This `ClusterRole` does not grant `delete` or `access` to the control-plane resources.

This role is intended for integration-focused tasks and grants the following access:

-   `get`, `list`, `create`, and `update` permissions for the `experiments`, `datasets`, and `registeredmodels` authorization-plugin pseudo-resources
-   Read access to MLflow resources and statuses
-   Permissions to interact with the MLflow tracking API and model registry

## Cluster roles for global prompt registry namespaces {#_cluster_roles_for_global_prompt_registry_namespaces .section}

!!! important
    Global prompt registry namespaces is a Technology Preview feature only. Technology Preview features are not supported with Red Hat production service level agreements \(SLAs\) and might not be functionally complete. Red Hat does not recommend using them in production. These features provide early access to upcoming product features, enabling customers to test functionality and provide feedback during the development process.

    For more information about the support scope of Red Hat Technology Preview features, see [Technology Preview Features Support Scope](https://access.redhat.com/support/offerings/techpreview/).

The MLflow Operator uses two additional `ClusterRoles` to provision RBAC bindings in global prompt registry namespaces. When an administrator designates a namespace as a global project, the Operator creates `RoleBindings` in that namespace that reference these `ClusterRoles`.

The `mlflow-operator-mlflow-view``ClusterRole` grants read-only access to MLflow resources. The Operator binds this role to all groups listed in the `allowedGroups` and `adminGroups` fields of the `Auth` custom resource.

The `mlflow-operator-mlflow-edit``ClusterRole` grants write access to MLflow resources. The Operator binds this role only to groups listed in the `adminGroups` field of the `Auth` custom resource.

The Operator manages these `RoleBindings` automatically. You do not need to create or modify them directly. For more information about configuring a global prompt registry namespace, see [Reusable system instructions](prompt-management-overview.md).
