---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Start basic workbenches owned by other users {#starting-basic-workbenches-owned-by-other-users}

OpenShift AI administrators can start a basic workbench for another existing user from the administration interface for basic workbenches.

## Prerequisites

-   You have logged in to OpenShift AI as a user with OpenShift AI administrator privileges.
-   You have launched the **Start basic workbench** application, as described in [Start a basic workbench](../develop/starting-a-basic-workbench.md).

## Procedure

1.  On the page that opens when you launch a basic workbench, click the **Administration** tab.

2.  On the **Administration** tab, perform the following actions:

    1.  In the **Users** section, locate the user whose workbench you want to start.

    2.  Click **Start workbench** beside the relevant user.

    3.  Complete the **Start a basic workbench** page.

    4.  Optional: Select the **Start workbench in current tab** checkbox if necessary.

    5.  Click **Start workbench**.

        After the server starts, you see one of the following behaviors:

        -   If you previously selected the **Start workbench in current tab** checkbox, the JupyterLab interface opens in the current tab of your web browser.
        -   If you did not previously select the **Start workbench in current tab** checkbox, the **Workbench status** dialog box prompts you to open the server in a new browser tab or in the current tab.

            The JupyterLab interface opens according to your selection.


## Verification

-   The JupyterLab interface opens.
