---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Deploy a per-tenant EvalHub instance {#evalhub-deploy-per-tenant}

Deploy a dedicated EvalHub instance in your namespace by using `tenancy: single` option in the EvalHub custom resource \(CR\). In the per-tenant mode, EvalHub runs in the same namespace as the workloads it serves.

## Prerequisites

-   The TrustyAI Service Operator is installed and operational in the cluster.
-   You have `namespace-admin` or `edit` role permissions in the namespace where you want to deploy EvalHub.

## About this task

The TrustyAI Service Operator automatically provisions role-based access control \(RBAC\) resources, enabling your team to evaluate AI models independently.

## Procedure

1.  Optional: For product environment, create a secret containing PostgreSQL database credentials in your namespace:

    ```terminal
    $ oc create secret generic evalhub-db-credentials \
      --from-literal=username=<database_username> \
      --from-literal=password=<database_password> \
      --from-literal=host=<database_host> \
      --from-literal=port=5432 \
      --from-literal=database=<database_name>
    ```

    Replace `<database_username>`, `<database_password>`, `<database_host>`, and `<database_name>` with your PostgreSQL database connection details.

2.  Create an EvalHub custom resource \(CR\) file with per-tenant deployment mode:

    ```yaml
    apiVersion: trustyai.opendatahub.io/v1
    kind: EvalHub
    metadata:
      name: evalhub
      namespace: <your_namespace>
    spec:
      tenancy: single
      replicas: 1
      database:
        type: sqlite
      providers:
        - lm-evaluation-harness
        - garak
        - garak-kfp
        - guidellm
        - lighteval
        - ibm-clear
      collections:
        - leaderboard-v2
        - safety-and-fairness-v1
        - toxicity-and-ethical-principles
      resources:
        requests:
          memory: "2Gi"
          cpu: "1000m"
        limits:
          memory: "4Gi"
          cpu: "2000m"
    ```

    where:

    `tenancy`
    :   Specifies the deployment mode. Set to `single` for a per-tenant instance scoped to this namespace. Note that with no `tenancy` value specified, the configuration defaults to `multi` for a shared multi-tenant deployment.

    `replicas`
    :   Specifies the number of EvalHub pods to create.

    `database.type`
    :   Specifies the storage backend. Set to `postgresql` for production or `sqlite` for development.

    `database.secret`
    :   Specifies the name of a Secret containing the PostgreSQL connection string. Required when `database.type` is `postgresql`.

    `providers`
    :   Specifies the list of built-in evaluation provider configurations to load at startup.

    `collections`
    :   Specifies the list of built-in benchmark collections to load at startup.

3.  Apply the EvalHub CR to your namespace:

    ```terminal
    $ oc apply -f evalhub.yaml
    ```

    The TrustyAI Operator reconciles the custom resource and automatically creates the following resources in the namespace:

    **Auto-provisioned resources**

    | Resource | Purpose |
    |---|---|
    | `evalhub-service` ServiceAccount | Identity for the EvalHub API server pod. |
    | `evalhub-<namespace>-job` ServiceAccount | Identity for evaluation Job pods. |
    | `evalhub-tenant-admin` Role | Full CRUD on EvalHub virtual resources and read-only access to MLflow experiments. |
    | `evalhub-user` Role | Read access to providers and collections, submit access through the proxy, and create access for MLflow experiments. |
    | `evalhub-tenant-admin-binding` RoleBinding | Binds the `evalhub-tenant-admin` Role to all ServiceAccounts in the namespace. |
    | ClusterRoleBindings | Grants the EvalHub ServiceAccount `system:auth-delegator` permissions for `TokenReview` and `SubjectAccessReview`. |

4.  Bind your principals to `evalhub-user` Role that operator creates for you for standard evaluation access. With this, team members can submit evaluation jobs and read evaluation collections and providers.

    -   To bind the `ServiceAccount` principle to the `evalhub-user` Role, do the following steps:

        1.  Create the ServiceAccount:

            ```terminal
            oc apply -f - <<EOF
            apiVersion: v1
            kind: ServiceAccount
            metadata:
              name: evalhub-job-runner
              namespace: <namespace>
            EOF
            ```

        2.  Bind to the operator-created `evalhub-user` Role:

            ```yaml
            apiVersion: rbac.authorization.k8s.io/v1
            kind: RoleBinding
            metadata:
              name: evalhub-job-runner-binding
              namespace: <namespace>
            roleRef:
              apiGroup: rbac.authorization.k8s.io
              kind: Role
              name: evalhub-user
            subjects:
            - kind: ServiceAccount
              name: evalhub-job-runner
              namespace: <namespace>
            ```

            Where:

            `<namespace>`
            :   Specifies the EvalHub instance namespace.

            `roleRef.name`
            :   Specifies the role to bind, such as `evalhub-user`.

            `subjects.name`
            :   Specifies the ServiceAccount name, such as `evalhub-job-runner`.

    -   To bind the `OpenShift User` principle to the `evalhub-user` Role, enter:

        ```terminal
        oc apply -f - <<EOF
        apiVersion: rbac.authorization.k8s.io/v1
        kind: RoleBinding
        metadata:
          name: evalhub-user-binding
          namespace: <namespace>
        roleRef:
          apiGroup: rbac.authorization.k8s.io
          kind: Role
          name: evalhub-user
        subjects:
          - kind: User
            name: afisher
            apiGroup: rbac.authorization.k8s.io
        EOF
        ```

        Where:

        `<namespace>`
        :   Specifies the EvalHub instance namespace.

        `roleRef.name`
        :   Specifies the role to bind, such as `evalhub-user`.

        `subjects.name`
        :   Specifies the OpenShift User name, such as `afisher`. Must match the OpenShift username as returned by `oc whoami`.

    -   To bind the `OpenShift Group` principle to the `evalhub-user` Role, do the following steps:

        1.  Create the OpenShift Group and add members to it:

            ```terminal
            oc adm groups new evaluation-team
            oc adm groups add-users evaluation-team afisher
            oc adm groups add-users evaluation-team nroy
            ```

        2.  Bind the group to the `evalhub-user` Role:

            ```terminal
            oc apply -f - <<EOF
            apiVersion: rbac.authorization.k8s.io/v1
            kind: RoleBinding
            metadata:
              name: evalhub-user-group-binding
              namespace: <namespace>
            roleRef:
              apiGroup: rbac.authorization.k8s.io
              kind: Role
              name: evalhub-user
            subjects:
              - kind: Group
                name: evaluation-team
                apiGroup: rbac.authorization.k8s.io
            EOF
            ```

            Where:

            `<namespace>`
            :   Specifies the EvalHub instance namespace.

            `roleRef.name`
            :   Specifies the role to bind, such as `evalhub-user`.

            `subjects.name`
            :   Specifies the OpenShift Group name, such as `evaluation-team`.

            !!! important
                After adding a user to a group, the user must re-authenticate by performing the `oc login` command to obtain a fresh OAuth token that includes the new group membership.


    {.choices}
5.  Access the API. All evaluation API requests must include the `X-Tenant` header set to the EvalHub instance namespace where you deployed EvalHub.


## Verification

Your per-tenant EvalHub instance is deployed and configured with RBAC access.

## Next steps

**Verification**

1.  Confirm that the operator provisioned the expected RBAC resources:

    ```terminal
    $ oc get role evalhub-tenant-admin evalhub-user -n <namespace>
    $ oc get rolebinding evalhub-tenant-admin-binding -n <namespace>
    $ oc get sa evalhub-service evalhub-<namespace>-job -n <namespace>
    ```

2.  Test API access with the correct tenant header:

    ```terminal
    oc auth can-i get providers.trustyai.opendatahub.io \
      -n <namespace> \
      --as=system:serviceaccount:<namespace>:evalhub-job-runner
    ```

3.  Submit an evaluation job:

    ```terminal
    evalhub eval run \
      --name mmlu-eval \
      --model-url http://vllm-server.<namespace>.svc.cluster.local:8000/v1 \
      --model-name meta-llama/Llama-3.2-1B-Instruct \
      --provider lm_evaluation_harness \
      --benchmark mmlu
    ```

    EvalHub creates the job pod in &lt;namespace&gt; using the evalhub-&lt;namespace&gt;-job ServiceAccount.


## Additional resources

-   [EvalHub tenancy deployment modes](evalhub-tenancy-modes-concept.md)
-   [Add a tenant-scoped collection by using a ConfigMap](evalhub-add-tenant-scoped-collection-configmap.md)
-   [Add a tenant-scoped provider by using a ConfigMap](evalhub-add-tenant-scoped-provider-configmap.md)
