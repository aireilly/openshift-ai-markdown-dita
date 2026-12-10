---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Create a custom workbench role {#creating-a-custom-workbench-role}

You can create a custom Kubernetes role that defines fine-grained permissions for workbench resources in a project by using the `oc` CLI or by importing a YAML definition in the OpenShift web console. After you apply the required label, the role becomes available for assignment in the OpenShift AI dashboard.

## Prerequisites

-   You have `cluster-admin` or project administrator privileges on the OpenShift cluster.
-   You have access to the `oc` CLI or the OpenShift web console.

## About this task

You can also create namespace-scoped `Role` objects directly from the OpenShift AI dashboard by using a form-based interface. For more information, see [creating-a-custom-role-in-dashboard.md\#](creating-a-custom-role-in-dashboard.md). Use the CLI procedure described here when you need to create `ClusterRole` objects or when you require advanced YAML customization.

## Procedure

1.  Define a `Role` or `ClusterRole` object that specifies the permissions you want to grant for workbench resources. Use a `Role` to scope permissions to a single project namespace, or use a `ClusterRole` to define a reusable role that can be assigned across multiple projects. Save the following YAML to a file, or prepare it for import in the OpenShift web console.

    The following example creates a namespace-scoped role that allows a user to view workbenches but not modify them:

    ```yaml
    apiVersion: rbac.authorization.k8s.io/v1
    kind: Role
    metadata:
      name: <role_name>
      namespace: <project_namespace>
      labels:
        opendatahub.io/dashboard: 'true'
    rules:
      - apiGroups:
          - kubeflow.org
        resources:
          - notebooks
        verbs:
          - get
          - list
          - watch
    ```

    To create a `ClusterRole` instead, set `kind: ClusterRole` and omit the `namespace` field:

    ```yaml
    apiVersion: rbac.authorization.k8s.io/v1
    kind: ClusterRole
    metadata:
      name: <role_name>
      labels:
        opendatahub.io/dashboard: 'true'
    rules:
      - apiGroups:
          - kubeflow.org
        resources:
          - notebooks
        verbs:
          - get
          - list
          - watch
    ```

    where:

    `<role_name>`
    :   Specifies a descriptive name for the role, such as `workbench-reader` or `workbench-operator`.

    `<project_namespace>`
    :   Specifies the namespace of the OpenShift AI project where the role applies. This field is required for a `Role` and must be omitted for a `ClusterRole`.

2.  Create the role by using one of the following methods:

    -   **CLI**: Apply the YAML file by running the following command:

        ```terminal
        $ oc apply -f <role_file>.yaml
        ```

    -   **OpenShift web console**: In the web console, click the **Import YAML** icon \(**\+**\) in the top navigation bar. Paste your YAML definition into the editor and click **Create**.
3.  Verify that the role was created and that the required label is present:

    ```terminal
    $ oc get role -n <project_namespace> <role_name> -o yaml
    ```

    Confirm that the `opendatahub.io/dashboard: 'true'` label is output in the `metadata.labels` section. This label is required for the role to display in the OpenShift AI dashboard.


## Verification

1.  Log in to the OpenShift AI dashboard.
2.  Navigate to the **Permissions** tab of the project where you created the role.
3.  Click **Manage Permissions** and verify that your custom role is displayed in the role selection list with an **AI role** label in the **Role type** column.

<related-links>
&#10;    <link href="creating-a-custom-role-in-dashboard.md" format="markdown"/>&#10;    <link href="custom-workbench-roles-reference.md" format="markdown"/>&#10;    <link format="html" href="https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/authentication_and_authorization/using-rbac" scope="external">&#10;      <linktext>Using RBAC to define and apply permissions (OpenShift documentation)</linktext>&#10;    </link>&#10;  
</related-links>
