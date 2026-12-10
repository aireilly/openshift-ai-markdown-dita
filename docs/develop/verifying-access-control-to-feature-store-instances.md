---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Assign and revoke permissions for Feature Store instances {#verifying-access-control-to-feature-store-instances}

You can verify that access to Feature Store instances is correctly assigned based on the user’s group or project access granted for a Feature Store project.

## Prerequisites

-   You are logged in to the OpenShift AI dashboard with administrator access.
-   At least one Feature Store instance is deployed in the cluster.

## Procedure

1.  Identify the user groups or data science projects that require access to a Feature Store instance.

2.  Assign permissions to grant the appropriate groups or data science projects access to the Feature Store instances.

    Access is based on user membership to a group or data science project that a Feature Store administrator has added through the Feature Store permissions configuration.

    For more information about configuring permissions, see [Feast permissions](https://docs.feast.dev/getting-started/concepts/permission).

3.  To revoke access, remove the entire group or data science project from the Feast permissions configuration.

    !!! note
        You cannot revoke permissions for individual users. You can revoke access only at the group or data science project level.

        OpenShift AI supports only group-based and data science project-based authorization policies.


## Verification

Verify the configuration by logging in as a user with restricted permissions:

1.  Log in to the OpenShift AI dashboard as a user whose permissions you want to verify.
2.  Navigate to **Data Science Projects** and create or edit a workbench.
3.  Confirm that the **Select Feature Store** dropdown displays only the Feature Store instances that the user has access to.

    The dropdown shows the instance name, namespace, and permission level for each accessible instance.

4.  Optional: Log in as a user with no access to Feature Store and confirm that no Feature Store instances appear in the dropdown.
5.  Optional: After revoking access for a user, ask the affected user to refresh the workbench creation page. Confirm that the previously visible Feature Store instance no longer appears in the **Select Feature Store** dropdown.

## Additional resources

-   [Feast permissions](https://docs.feast.dev/getting-started/concepts/permission)
