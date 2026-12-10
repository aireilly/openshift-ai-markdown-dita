---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Edit router configurations {#editing-router-configs}

You can edit, duplicate, or delete existing router configurations from the **Router Configs** page.

## Prerequisites

-   You have logged in to OpenShift AI with administrator privileges.
-   You have created at least one router configuration.

## Procedure

1.  To edit a router configuration::

    1.  In the OpenShift AI dashboard, click **Settings**.

    2.  Click **llm-d routing configurations**.

    3.  Click the action menu \(⋮\) next to the configuration you want to modify.

    4.  Click **Edit**.

    5.  Modify the configuration:

        You can update the form fields or edit the YAML configuration directly.

        !!! note
            The form fields above the YAML editor will overwrite the corresponding values in the YAML when you save. If you need to configure multiple supported topologies, you must edit the YAML directly because the topology type form field only allows one selection.

    6.  Click **Save**.

2.  To duplicate a router configuration::

    1.  In the OpenShift AI dashboard, click **Settings**.

    2.  Click **llm-d routing configurations**.

    3.  Click the action menu \(⋮\) next to the configuration you want to copy.

    4.  Click **Duplicate**.

    5.  Edit the `metadata.name` field to provide a unique name for the duplicate configuration.

    6.  Modify the `supported-topologies` annotation or router settings as needed.

    7.  Click **Save**.

3.  To delete a router configuration::

    1.  In the OpenShift AI dashboard, click **Settings**.

    2.  Click **llm-d routing configurations**.

    3.  Click the action menu \(⋮\) next to the configuration you want to remove.

    4.  Click **Delete**.

    5.  In the confirmation dialog, click **Delete** to confirm.

        !!! note
            Deleting a router configuration does not affect existing deployed models that reference it via baseRefs. However, users will no longer be able to select this configuration when deploying new models.


## Verification

1.  On the **llm-d routing configurations** page, verify that your changes appear correctly.
2.  If you edited or created a router configuration, navigate to the model deployment wizard and verify that it appears in the advanced routing section for compatible topologies.
