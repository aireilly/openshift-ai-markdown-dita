---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Manage existing topology configurations {#managing-existing-topology-configs}

You can edit, duplicate, or delete existing topology configurations from the **llm-d topology configurations** page.

## Prerequisites

-   You have logged in to OpenShift AI with administrator privileges.
-   You have installed the model serving platform.
-   You have enabled the `llmdTemplates` feature flag in the `OdhDashboardConfig` resource.
-   You understand the four LLM deployment topology patterns and their hardware requirements.

## Procedure

1.  To edit a topology configuration::

    1.  Click the action menu \(⋮\) next to the configuration you want to modify.

    2.  Click **Edit**.

    3.  Modify the YAML configuration in the editor.

    4.  Click **Save**.

2.  To duplicate a topology configuration::

    1.  Click the action menu \(⋮\) next to the configuration you want to copy.

    2.  Click **Duplicate**.

    3.  Edit the `metadata.name` field to provide a unique name for the duplicate configuration.

    4.  Modify resource allocations or worker settings as needed.

    5.  Click **Save**.

3.  To delete a topology configuration::

    1.  Click the action menu \(⋮\) next to the configuration you want to remove.

    2.  Click **Delete**.

    3.  In the confirmation dialog, click **Delete** to confirm.

        !!! note
            Deleting a topology configuration does not affect existing deployed models that reference it. However, users will no longer be able to select this configuration when deploying new models.


## Additional resources

-   [LLM deployment topology patterns](llm-deployment-topology-patterns.md)
-   [Managing topology configuration templates](managing-topology-configs.md)
-   [Troubleshoot topology configuration](troubleshoot-topology-configs.md)
