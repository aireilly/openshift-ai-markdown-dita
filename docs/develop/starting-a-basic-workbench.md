---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Start a basic workbench {#starting-a-basic-workbench}

You can start a basic workbench from the **Start basic workbench** tile to develop models in a browser-based IDE. The workbench runs on the cluster, giving you access to larger resources while keeping data secure.

## Prerequisites

-   You are logged in to Red Hat OpenShift AI.
-   You are starting the workbench for the first time or you stopped your workbench.
-   You know the names and values you want to use for any environment variables in your workbench environment, for example, `AWS_SECRET_ACCESS_KEY`.
-   If you want to work with a large data set, your administrator has increased the storage capacity of your workbench.
-   If your workload requires GPU acceleration, your administrator has assigned accelerators to your workbench.

## About this task

The basic workbench uses a server-client architecture. The workbench runs in a container on the Red Hat OpenShift cluster, and the IDE interface opens in your web browser. All commands that you enter in the IDE run on the cluster. If you require extra power for use with large datasets, you can assign accelerators to your workbench to optimize performance.

## Procedure

1.  In the left navigation pane, click **Applications** → **Enabled**.

2.  On the **Enabled** page, locate the **Start basic workbench** tile.

3.  Click **Open application**.

    The **Workbench control panel** opens displaying the **Start a basic workbench** page.

4.  Start a basic workbench.

    1.  In the **Workbench image** section, select the workbench image to use for your workbench.

        Different workbench images have different packages installed by default. Click the help icon \(?\) next to a workbench image name to view a list of its included packages.

        If an expected workbench image is not visible, contact your OpenShift AI administrator.

    2.  If the workbench image contains multiple versions, select the version of the workbench image from the **Versions** section.

        !!! note
            When a new version of a workbench image is released, the previous version remains available and supported on the cluster. This gives you time to migrate your work to the latest version of the workbench image.

    3.  In the **Deployment size** section, from the **Hardware profile** list, select a suitable hardware profile for your workbench.

        The hardware profile specifies the CPU and memory requests and limits for the container.

    4.  Optional: To change the default values, click **Customize resource requests and limits**.

    5.  Optional: Select and specify values for any new **Environment variables**.

        The interface stores these variables so that you only need to enter them once. Example variable names for common environment variables are automatically provided for frequently integrated environments and frameworks, such as Amazon Web Services \(AWS\).

        !!! important
            Select the **Secret** checkbox for variables with sensitive values that must remain private, such as passwords.

    6.  Optional: Check **Start workbench in current tab**.

    7.  Click **Start workbench**.

        The **Workbench status** progress indicator is displayed. Click the **Events log** tab to view additional information about the workbench creation process. Depending on the deployment size and resources you requested, starting the workbench can take up to several minutes. Only click **Cancel** if you want to cancel the workbench creation.

        After the server starts, you see one of the following behaviors:

        -   If you selected **Start workbench in current tab** in the preceding step, the IDE interface opens in the current tab of your web browser.
        -   If you did not select **Start workbench in current tab**, the **Workbench status** dialog box prompts you to open the server in a new tab or the current tab.

## Verification

-   The IDE interface opens.

!!! important
    If you see the "Unable to load workbench configuration options" error message, contact your administrator. They can review the logs associated with your workbench pod to determine the cause.

## Additional resources

-   [Adding users to OpenShift AI user groups](../configure/adding-users-to-user-groups.md)
