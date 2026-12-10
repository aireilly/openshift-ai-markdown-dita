---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# RBAC model for MLflow API usage {#rbac-model-api-usage}

The MLflow server authorizes every API request by using a Kubernetes `SelfSubjectAccessReview`. The server uses the caller’s bearer token to determine if the token has permission to perform a specific verb on an MLflow pseudo-resource within the target project namespace.

The authorization checks use the `mlflow.kubeflow.org` API group. These *pseudo-resources* are used solely for role-based access control \(RBAC\) policy evaluation. Pseudo-resources are not actual Kubernetes resources or Custom Resource Definitions \(CRDs\), they do not exist as objects on the cluster. You cannot create, list, or inspect pseudo-resources by using the Kubernetes API or command-line tools such as `kubectl`.

Access is granted through standard Kubernetes `Role`, `ClusterRole`, `RoleBinding` and `ClusterRoleBinding` objects.

The workspace name serves as the Kubernetes namespace for access checks. The MLflow API access is project-scoped.

The following table outlines primary pseudo-resources:

**MLflow pseudo-resources**

<table>
<thead>
<tr><th>Pseudo-resource</th><th>Controls access to</th></tr>
</thead>
<tbody>
<tr><td><p><code>experiments</code></p></td><td><p>Experiments, runs, traces, artifacts, logged models, scorers, and related tracking operations.</p></td></tr>
<tr><td><p><code>registeredmodels</code></p></td><td><p>Registered models, model versions, and prompts.</p></td></tr>
<tr><td><p><code>datasets</code></p></td><td><p>Evaluation datasets and related data set operations.</p></td></tr>
</tbody>
</table>

**Role assignments for MLflow API usage**

The Red Hat OpenShift AI admin, edit, and view roles include the permissions required for MLflow API authorization checks through aggregate `ClusterRoles`. These roles allow users to interact with MLflow components within their assigned namespaces.

Workloads or agents that require MLflow API access without using broad human-facing roles can use built-in integration roles. For example, a dedicated mlflow-integration `ClusterRole` is available for service accounts that need to perform automated tracking or model registry tasks.

**Resource-name granularity**

The MLflow Kubernetes authorization plugin allows you to assign permissions with `resourceName` granularity. For example, you can restrict an agent so that it sends traces to only a specific experiment by defining the following attributes in the RBAC policy:

-   `resourceName`: The name of the specific experiment
-   `resource`: `experiments`
-   `apiGroup`: `mlflow.kubeflow.org`
-   `verbs`: `get`, `list`, `update`

**RBAC for global prompt registry namespaces**

!!! important
    Global prompt registry namespaces is a Technology Preview feature only. Technology Preview features are not supported with Red Hat production service level agreements \(SLAs\) and might not be functionally complete. Red Hat does not recommend using them in production. These features provide early access to upcoming product features, enabling customers to test functionality and provide feedback during the development process.

When an administrator configures a global prompt registry namespace, the MLflow Operator automatically creates `RoleBindings` in that namespace so that users can access shared prompts across projects. The Operator monitors for the `opendatahub.io/global-mlflow-workspace` label on namespace objects and provisions the following `RoleBindings`:

`odh-group-mlflow-view`
:   References the `mlflow-operator-mlflow-view``ClusterRole`. Grants read-only access to MLflow resources in the global namespace. Bound to all groups in the `allowedGroups` and `adminGroups` fields of the `Auth` custom resource.

`odh-group-mlflow-edit`
:   References the `mlflow-operator-mlflow-edit``ClusterRole`. Grants write access to MLflow resources in the global namespace. Bound only to groups in the `adminGroups` field of the `Auth` custom resource.

The `Auth` custom resource uses the `services.platform.opendatahub.io/v1alpha1` API version. The resource name is `auth`. The Operator reads the `spec.allowedGroups` and `spec.adminGroups` fields to identify the groups that receive view and edit access.

The Operator manages the full lifecycle of these `RoleBindings`:

-   When an administrator removes the namespace label, the Operator deletes both `RoleBindings` from that namespace.
-   When the `allowedGroups` or `adminGroups` fields in the `Auth` custom resource change, the Operator re-reconciles `RoleBindings` across all labeled namespaces.
-   If the `Auth` custom resource is unavailable, the Operator removes any existing managed `RoleBindings` rather than preserving potentially stale permissions.
-   If Kubernetes garbage collection deletes the `MLflow` custom resource that owns the `RoleBindings`, it removes the `RoleBindings` automatically.

Allow up to 60 seconds for RBAC changes to propagate after a namespace label or `Auth` custom resource change.

## Additional resources

-   [Technology Preview Features Support Scope](https://access.redhat.com/support/offerings/techpreview/)
