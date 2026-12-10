---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Disable applications connected to OpenShift AI {#disabling-applications-connected}

You can disable applications and components so that they do not appear on the OpenShift AI dashboard when you no longer want to use them, for example, when data scientists no longer use an application or when the application license expires.

## Prerequisites

-   You have logged in to the OpenShift web console.
-   You are part of the `cluster-admins` user group in OpenShift.
-   You have installed or configured the service on your OpenShift cluster.
-   The application or component that you want to disable is enabled and visible on the **Enabled** page.

## About this task

Disabling unused applications allows your data scientists to manually remove these application tiles from their OpenShift AI dashboard so that they can focus on the applications that they are most likely to use. See [Removing disabled applications from the dashboard](https://docs.redhat.com/en/documentation/red_hat_openshift_ai_self-managed/3.5/html/working_with_connected_applications/removing-disabled-applications_connected-apps) for more information about manually removing application tiles.

## Procedure

1.  In the OpenShift web console, switch to the **Administrator** perspective.

2.  Switch to the `redhat-ods-applications` project.

3.  Go to the **Installed Operators** page. The navigation path depends on your OpenShift version:

    -   On OpenShift 4.20 and later, click **Ecosystem** → **Installed Operators**.
    -   On OpenShift 4.19, click **Operators** → **Installed Operators**.
4.  Click on the Operator that you want to uninstall. You can enter a keyword into the **Filter by name** field to help you find the Operator faster.

5.  Delete any Operator resources or instances by using the tabs in the Operator interface.

    During installation, some Operators require the administrator to create resources or start process instances using tabs in the Operator interface. These must be deleted before the Operator can uninstall correctly.

6.  On the **Operator Details** page, click the **Actions** drop-down menu and select **Uninstall Operator**.

    An **Uninstall Operator?** dialog box is displayed.

7.  Select **Uninstall** to uninstall the Operator, Operator deployments, and pods. After this is complete, the Operator stops running and no longer receives updates.

    !!! important
        Removing an Operator does not remove any custom resource definitions or managed resources for the Operator. Custom resource definitions and managed resources still exist and must be cleaned up manually. Any applications deployed by your Operator and any configured off-cluster resources continue to run and must be cleaned up manually.


## Verification

-   The Operator is uninstalled from its target clusters.
-   The Operator is no longer displayed on the **Installed Operators** page.
-   The disabled application is no longer available for your data scientists to use, and is marked as `Disabled` on the **Enabled** page of the OpenShift AI dashboard. This action may take a few minutes to occur following the removal of the Operator.
