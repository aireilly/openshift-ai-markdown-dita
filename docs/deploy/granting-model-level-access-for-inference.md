---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Grant model-level access for inference workloads {#granting-model-level-access-for-inference}

You can grant model-level RBAC access so that inference consumers can use publisher-path URLs to access models without needing per-instance RBAC updates on every version rotation. Model-level access uses the `serving.opendatahub.io/models` virtual resource for authorization, providing a stable identity that survives version changes in routing groups.

## Prerequisites

-   Authentication is enabled on your `LLMInferenceService` resources. To verify, run `oc get llminferenceservice <name> -n <namespace> -o jsonpath='{.metadata.annotations.security\.opendatahub\.io/enable-auth}'` and confirm the result is `true` or empty, which indicates the default enabled state. For more information, see [Enable authentication and authorization for an LLM inference service](#enabling-authentication-and-authorization-for-llm-inference-service).
-   You have access to the OpenShift CLI \(`oc`\).
-   You have `admin` or `cluster-admin` permissions on the namespace where the `LLMInferenceService` resources are deployed.

## About this task

!!! note
    Namespace viewers, editors, and administrators automatically receive model-level access through ClusterRole aggregation without additional configuration. You only need to create explicit Role and RoleBinding resources when you want to grant model-level access to users or service accounts that do not have namespace-level roles.

## Procedure

1.  Determine whether to use model-level or instance-level RBAC for your access pattern.

    **When to use each RBAC pattern**

    <table>
    <thead>
    <tr><th>Access pattern</th><th>Use model-level RBAC</th><th>Use instance-level RBAC</th></tr>
    </thead>
    <tbody>
    <tr><td><p>Controlled deployment with version rotations</p></td><td><p>Yes. Publisher-path URLs reference the model name, which is stable across versions.</p></td><td><p>Not recommended. Per-participant URLs reference the <code>LLMInferenceService</code> name, which changes with each new version.</p></td></tr>
    <tr><td><p>Standalone deployment with a single version</p></td><td><p>Optional. Model-level access works for standalone deployments.</p></td><td><p>Yes. Per-participant URLs are stable when there is no version rotation.</p></td></tr>
    <tr><td><p>Batch processing with delegation</p></td><td><p>Yes. Use the <code>delegate</code> sub-resource for batch processor service accounts.</p></td><td><p>Not recommended. The batch processor should use model-level access for controlled deployments.</p></td></tr>
    </tbody>
    </table>

2.  Create a `Role` that grants `post` access to the `models` resource in the target namespace:

    ```yaml
    apiVersion: rbac.authorization.k8s.io/v1
    kind: Role
    metadata:
      name: model-access
      namespace: <namespace>
    rules:
    - apiGroups:
      - serving.opendatahub.io
      resources:
      - models
      verbs:
      - post
    ```

    This grants access to all models in the namespace.

    !!! note
        The `post` verb and the `models` resource in the `serving.opendatahub.io` API group are virtual constructs enforced by the gateway authorization policy, not standard Kubernetes API resources. Running `oc auth can-i post models.serving.opendatahub.io` produces warnings about an unknown verb and resource type. These warnings are expected. To verify that model-level RBAC is configured correctly, send an authenticated inference request as shown in the Verification section.

    To restrict access to specific models, add a `resourceNames` field with publisher-qualified model names:

    ```yaml
    rules:
    - apiGroups:
      - serving.opendatahub.io
      resources:
      - models
      verbs:
      - post
      resourceNames:
      - "publishers/<namespace>/models/<model-name>"
    ```

3.  Create a `RoleBinding` to bind the role to the target user or service account:

    ```yaml
    apiVersion: rbac.authorization.k8s.io/v1
    kind: RoleBinding
    metadata:
      name: model-access-binding
      namespace: <namespace>
    subjects:
    - kind: User
      name: <username>
      apiGroup: rbac.authorization.k8s.io
    roleRef:
      kind: Role
      name: model-access
      apiGroup: rbac.authorization.k8s.io
    ```

4.  Apply the Role and RoleBinding:

    ```terminal
    $ oc apply -f <role-file>.yaml
    $ oc apply -f <rolebinding-file>.yaml
    ```

5.  Optional: To grant delegation access for batch processing, create an additional Role that includes the `delegate` sub-resource:

    ```yaml
    apiVersion: rbac.authorization.k8s.io/v1
    kind: Role
    metadata:
      name: model-access-delegate
      namespace: <namespace>
    rules:
    - apiGroups:
      - serving.opendatahub.io
      resources:
      - models/delegate
      verbs:
      - post-delegate
    ```

    Bind this role to the batch processor service account. Regular users who lack the `post-delegate` permission cannot forward requests on behalf of other users.


## Verification

-   Send an authenticated request to a publisher-path URL to verify access:

    ```terminal
    $ curl -H "Authorization: Bearer <token>" \
        https://<gateway-url>/publishers/<namespace>/models/<model-name>/v1/models
    ```

    A `200 OK` response confirms that model-level RBAC is configured correctly. A `403 Forbidden` response indicates that the user or service account lacks the required `post` permission on the `models` resource. A `500 Internal Server Error` response might indicate that the `LLMInferenceService` backend is not ready rather than an RBAC misconfiguration. Before troubleshooting RBAC, verify that the `LLMInferenceService` shows `Ready=True` by running `oc get llminferenceservice <name> -n <namespace>`.
