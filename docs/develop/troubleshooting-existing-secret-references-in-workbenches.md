---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Troubleshooting reference: Existing secret references in workbenches {#troubleshooting-existing-secret-references-in-workbenches}

If you encounter errors when referencing existing Kubernetes Secrets as environment variables in a workbench, review the following troubleshooting scenarios to identify the cause and resolve the issue.

Workbench fails to start with a `CreateContainerConfigError` status
:   **Problem**

    A referenced Kubernetes Secret was deleted from the project namespace after it was attached to the workbench. The workbench container specification includes a `secretKeyRef` entry that references a secret that no longer exists, which prevents the container from starting.

    **Resolution**

    Open the workbench edit form by clicking the action menu \(**⋮**\) beside the workbench and selecting **Edit workbench**. In the **Environment variables** section, locate the danger alert for the missing secret. The alert reads: "Secret "&lt;secret\_name&gt;" was not found. This workbench cannot start until the missing secret is restored or removed." Click **Remove this reference** to remove the broken reference, then click **Update workbench**. Alternatively, restore the deleted secret in the project namespace and restart the workbench.

Secret does not appear in the **Existing secret** dropdown
:   **Problem**

    The secret does not meet the eligibility criteria for the existing secret dropdown. A secret might be excluded for one or more of the following reasons:

    -   The secret type is not `Opaque`.
    -   The secret has connection-type annotations \(`opendatahub.io/connection-type-protocol` or `opendatahub.io/connection-type-ref`\), which identify it as a connection managed by OpenShift AI.
    -   The secret has the `opendatahub.io/dashboard=true` label, which identifies it as a dashboard-managed resource.
    -   The secret is not in the same namespace as the data science project.

    **Resolution**

    Verify the secret type and annotations by running the following command:

    ```terminal
    $ oc get secret <secret_name> -n <project_namespace> -o jsonpath='{.type}{"\n"}{.metadata.annotations}{"\n"}{.metadata.labels}'
    ```

    Replace `<secret_name>` with the name of the secret and `<project_namespace>` with the name of your data science project namespace.

    Confirm that the type is `Opaque`, that no connection-type annotations are present, and that the `opendatahub.io/dashboard` label is not set to `true`. If the secret type is not `Opaque`, re-create the secret as type `Opaque`. If connection-type annotations are present, the secret is managed by the connections framework and should be attached through the **Connections** section instead.

**Existing secret** option displays a permission error
:   **Problem**

    You do not have permission to list secrets in the project namespace. The **Existing secret** variable type displays the message: "You do not have permission to list secrets in this project."

    **Resolution**

    Contact your cluster administrator to request the `secrets list` permission in the project namespace. After the permission is granted, reload the workbench form.

Previously selected keys are no longer visible in the edit form
:   **Problem**

    A referenced secret was modified externally, such as during a credential rotation, and one or more previously selected key names no longer exist in the secret. When you edit the workbench, the form does not display the missing keys.

    **Resolution**

    In the edit form, expand the affected secret entry and verify which keys are still available. Clear any keys that are no longer valid, select the updated keys if needed, and then click **Update workbench**.

Environment variable name conflict warning is displayed in the workbench form
:   **Problem**

    The same environment variable key name is defined in multiple sources, such as across existing secrets, inline secrets, or connections. The form displays a warning titled "Environment variable name conflicts" indicating that only the last value for each duplicate key takes effect at runtime.

    **Resolution**

    Expand the **Show conflicts** section in the warning to identify which key names are duplicated and in which sources. To resolve a conflict, clear the conflicting key from one source, remove a secret reference, or rename an inline key.

Environment variable values are stale after credential rotation
:   **Problem**

    Environment variables from existing secrets are set when the workbench starts. Changing secret values externally after the workbench has started does not update the running workbench.

    **Resolution**

    Restart the workbench to pick up the new secret values. Stop the workbench from the **Workbenches** tab by clicking the status label in the **Status** column, confirming the action in the dialog that opens, and then starting the workbench again.
