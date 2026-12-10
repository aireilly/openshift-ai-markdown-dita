---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Grant access to EvalHub {#evalhub-grant-access-to-evalhub}

Grant tenant users access to EvalHub by creating a `Role` and `RoleBinding` in the tenant namespace. EvalHub supports three types of principals.

## Prerequisites

-   You have permissions to create `Role` and `RoleBinding` resources in the tenant namespace.
-   You have impersonation privileges to verify access with `oc auth can-i --as`.
-   You have set up the target namespace as an EvalHub tenant.
-   You have identified which virtual resources and verbs to grant. See [evalhub-roles-reference.md\#](evalhub-roles-reference.md) for available resources.

## Procedure

1.  Select the type of principal that matches your use case from the following table:

    **Principal types**

    <table>
    <thead>
    <tr><th>Principal type</th><th>Token source</th><th>Use case</th></tr>
    </thead>
    <tbody>
    <tr><td><p><code>ServiceAccount</code></p></td><td><p>Mounted pod token or long-lived token</p></td><td><p>Automation, CI/CD pipelines, agents using Model Context Protocol (MCP)</p></td></tr>
    <tr><td><p>OpenShift User</p></td><td><p><code>oc whoami -t</code></p></td><td><p>Interactive use</p></td></tr>
    <tr><td><p>OpenShift Group</p></td><td><p>User token with group membership</p></td><td><p>Team-based access</p></td></tr>
    </tbody>
    </table>

2.  Create a `Role` in the tenant namespace that grants access to the required EvalHub virtual resources:

    ```yaml
    apiVersion: rbac.authorization.k8s.io/v1
    kind: Role
    metadata:
      name: evalhub-evaluator
      namespace: <namespace>
    rules:
      - apiGroups: ["trustyai.opendatahub.io"]
        resources: ["evaluations", "collections", "providers"]
        verbs: ["get", "list", "create", "update", "delete"]
      - apiGroups: ["mlflow.kubeflow.org"]
        resources: ["experiments"]
        verbs: ["create", "get"]
    ```

    Apply the `Role`:

    ```terminal
    $ oc apply -f evalhub-evaluator-role.yaml
    ```

3.  Create a `RoleBinding` to bind the principal to the `Role` depending on the selected type.

    -   To grant access to a ServiceAccount:

        ```yaml
        apiVersion: rbac.authorization.k8s.io/v1
        kind: RoleBinding
        metadata:
          name: my-sa-evalhub-access
          namespace: <namespace>
        subjects:
          - kind: ServiceAccount
            name: my-sa
            namespace: <namespace>
        roleRef:
          kind: Role
          name: evalhub-evaluator
          apiGroup: rbac.authorization.k8s.io
        ```

        Apply the `RoleBinding` by the command:

        ```terminal
        $ oc apply -f my-sa-evalhub-access.yaml
        ```

        To obtain a bearer token for a `ServiceAccount`, run the following command:

        ```terminal
        $ export TOKEN=$(oc create token my-sa -n <namespace> --duration=1h)
        ```

    -   To grant access to an OpenShift User:

        ```yaml
        apiVersion: rbac.authorization.k8s.io/v1
        kind: RoleBinding
        metadata:
          name: user-evalhub-access
          namespace: <namespace>
        subjects:
          - kind: User
            name: <user_name>
        roleRef:
          kind: Role
          name: evalhub-evaluator
          apiGroup: rbac.authorization.k8s.io
        ```

        Apply the user `RoleBinding`:

        ```terminal
        $ oc apply -f user-evalhub-access.yaml
        ```

        To obtain a bearer token for an OpenShift User, log in as the user and run the following command:

        ```terminal
        $ export TOKEN=$(oc whoami -t)
        ```

    -   To grant access to an OpenShift Group:

        ```yaml
        apiVersion: rbac.authorization.k8s.io/v1
        kind: RoleBinding
        metadata:
          name: team-evalhub-access
          namespace: <namespace>
        subjects:
          - kind: Group
            name: evalhub-users
        roleRef:
          kind: Role
          name: evalhub-evaluator
          apiGroup: rbac.authorization.k8s.io
        ```

        Apply the group `RoleBinding`:

        ```terminal
        $ oc apply -f team-evalhub-access.yaml
        ```

        To obtain a bearer token for a Group member, log in as a user who belongs to the group and run the following command:

        ```terminal
        $ export TOKEN=$(oc whoami -t)
        ```


## Verification

-   Verify that the principal has the expected permissions on the EvalHub virtual resources by using `oc auth can-i`.
    -   For a `ServiceAccount`:

        ```terminal
        $ oc auth can-i create evaluations.trustyai.opendatahub.io \
            -n <namespace> \
            --as=system:serviceaccount:<namespace>:my-sa
        ```

    -   For an OpenShift User:

        ```terminal
        $ oc auth can-i create evaluations.trustyai.opendatahub.io \
            -n <namespace> \
            --as=<user_name>
        ```

    -   For an OpenShift Group:

        ```terminal
        $ oc auth can-i create evaluations.trustyai.opendatahub.io \
            -n <namespace> \
            --as=<user_name> --as-group=evalhub-users
        ```

        Each command should return `yes`.
