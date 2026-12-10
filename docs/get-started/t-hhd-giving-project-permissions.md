---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Give project permissions {#t-hhd-giving-project-permissions}

Later in this tutorial, your workbench sends requests to the OGX service \(for the AI Playground\) in your project. OGX authenticates every request with the service account that runs your workbench, so that service account needs permission to view the project. You only have to do this once per project.

## Prerequisites

-   You have created a project, as described in [Create a project](t-hhd-creating-a-project.md).

## About this task

The following procedure describes how to add the permission from the OpenShift console. If you are familiar with OpenShift and can access the cluster from the command line, you can add it with the following command instead of completing the procedure:

```terminal
oc apply -n <your-project-name> -f https://github.com/rh-aiservices-bu/hospital-helpdesk/raw/main/setup/ogx-permissions.yaml
```

## Procedure

1.  In the OpenShift AI dashboard, click the application launcher icon and then select the **OpenShift Console** option.

    ![OpenShift Console Link](../images/t-hhd-ds-project-ocp-link.png)

2.  In the OpenShift console, click **\+** in the top navigation bar, and then click **Import YAML**.

    ![Add resources Icon](../images/t-hhd-ocp-console-add-icon.png)

3.  Click the down arrow next to the project name, and then select your project from the list of projects. If needed, type the name of your project in the **Select project** search field.

    ![Select a project](../images/t-hhd-ocp-console-select-project.png)

4.  Verify that you selected the correct project.

    ![Selected project](../images/t-hhd-ocp-console-project-selected.png)

5.  Copy the following code and paste it into the **Import YAML** editor.

    ```yaml
    ---
    apiVersion: rbac.authorization.k8s.io/v1
    kind: RoleBinding
    metadata:
      name: ogx-access
    roleRef:
      apiGroup: rbac.authorization.k8s.io
      kind: ClusterRole
      name: view
    subjects:
      - kind: Group
        apiGroup: rbac.authorization.k8s.io
        name: system:serviceaccounts
    ```

6.  Click **Create**.


## Verification

In the OpenShift console, the `Resources successfully created` message appears, with `ogx-access` listed.

## Next steps

You can continue to deploying and using your GenAI model in [Get your first model running](t-hhd-get-your-first-model-running.md).
