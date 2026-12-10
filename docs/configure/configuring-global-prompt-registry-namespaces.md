---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Configure global prompt registry namespaces {#configuring-global-prompt-registry-namespaces}

Configure a global MLflow namespace to share organization-curated prompts across all projects in OpenShift AI.

## Prerequisites

-   You have OpenShift AI administrator privileges.
-   The `mlflowoperator` component is set to `Managed` in the `DataScienceCluster` custom resource \(CR\).
-   Gen AI Studio is enabled: `spec.dashboardConfig.genAiStudio` is set to `true` in the `OdhDashboardConfig` CR.
-   Prompt management is enabled: `spec.dashboardConfig.promptManagement` is set to `true` in the `OdhDashboardConfig` CR.
-   An MLflow server instance is running in the target namespace with one or more prompts registered. The MLflow Operator creates RBAC bindings only when an active MLflow server is present in the namespace.

## About this task

!!! important
    Global prompt registry namespaces is a Technology Preview feature only. Technology Preview features are not supported with Red Hat production service level agreements \(SLAs\) and might not be functionally complete. Red Hat does not recommend using them in production. These features provide early access to upcoming product features, enabling customers to test functionality and provide feedback during the development process.

    For more information about the support scope of Red Hat Technology Preview features, see [Technology Preview Features Support Scope](https://access.redhat.com/support/offerings/techpreview/).

Share organization-curated prompts with users across projects by configuring the global MLflow prompt registry namespace. When you configure the global namespace, the MLflow Operator creates the required RBAC bindings automatically.

You can configure the global namespace from the OpenShift AI dashboard or by editing the `OdhDashboardConfig` custom resource \(CR\) directly.

## Procedure

-   To configure the global namespace from the dashboard:

    1.  In the OpenShift AI dashboard, click **Settings** → **General settings**.

    2.  In the **Global project** section, select the project that contains the prompts you want to share.

    3.  Click **Save changes**.

-   To configure the global namespace by editing the CR:

    1.  Log in to OpenShift as a user with OpenShift AI administrator privileges.

    2.  Edit the `OdhDashboardConfig` CR to add the target namespace to the `spec.globalMLflowNamespaces` field.

        In the following example, replace `<namespace>` with the name of the namespace that contains the MLflow prompt registry you want to share:

        ```yaml
        apiVersion: opendatahub.io/v1alpha
        kind: OdhDashboardConfig
        metadata:
          name: odh-dashboard-config
          namespace: redhat-ods-applications
        spec:
          globalMLflowNamespaces:
            - <namespace>
          # ...
        ```

        !!! note
            The `globalMLflowNamespaces` field is limited to a single namespace entry. This field is located directly under `spec`, not under `spec.dashboardConfig`.

    3.  Apply the `opendatahub.io/global-mlflow-workspace` label to the target namespace.

        In the following command, replace `<namespace>` with the same namespace name you added to `globalMLflowNamespaces`:

        ```terminal
        $ oc label namespace <namespace> opendatahub.io/global-mlflow-workspace=mlflow
        ```

        This label triggers the MLflow Operator to create `mlflow-view` RBAC bindings in the target namespace so that users can browse prompts from that namespace. The Operator responds to this label only when an active MLflow server instance is present in the namespace.

    4.  Allow up to 60 seconds for the configuration change to take effect.


## Verification

-   Verify that the `mlflow-view` RoleBinding was created in the target namespace:

    ```terminal
    $ oc get rolebindings -n <namespace> | grep mlflow-view
    ```

-   Log in to the OpenShift AI dashboard as a non-administrator user who has a project with a configured playground. Open the Gen AI Studio playground, click **Load Prompt**, and verify that the **Global prompts** tab displays prompts from the configured namespace.

## Additional resources

-   [Dashboard configuration options](ref-dashboard-configuration-options.md)
-   [Reusable system instructions](../develop/prompt-management-overview.md)
