---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Access basic workbenches owned by other users {#accessing-basic-workbenches-owned-by-other-users}

OpenShift AI administrators can access basic workbenches that are owned by other users to correct configuration errors or to help them troubleshoot problems with their environment.

## Prerequisites

-   You have logged in to OpenShift AI as a user with OpenShift AI administrator privileges.
-   You have launched the **Start basic workbench** application, as described in [Start a basic workbench](../develop/starting-a-basic-workbench.md).
-   The workbench that you want to access is running.

## Procedure

1.  On the page that opens when you launch a basic workbench, click the **Administration** tab.

2.  On the **Administration** page, perform the following actions:

    1.  In the **Users** section, locate the user that the workbench belongs to.

    2.  Click **View server** beside the relevant user.

    3.  On the **Workbench control panel** page, click **Access workbench**.


## Verification

-   The JupyterLab interface opens in the user’s workbench.
