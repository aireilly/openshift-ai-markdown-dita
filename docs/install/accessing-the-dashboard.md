---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Access the dashboard {#accessing-the-dashboard}

After you have installed OpenShift AI and added users, you can access the URL for your OpenShift AI console and share the URL with the users to let them log in and work on their models.

## Prerequisites

-   You have installed OpenShift AI on your OpenShift cluster.
-   You have added at least one user to the user group for OpenShift AI.

## Procedure

1.  Log in to OpenShift web console.

2.  Click the application launcher \(![The application launcher](../images/osd-app-launcher.png)\).

3.  Right-click **Red Hat OpenShift AI** and copy the URL for your OpenShift AI instance.

4.  Provide this instance URL to your data scientists to let them log in to OpenShift AI.

    !!! important
        Starting with OpenShift AI version 3.4 EA1, the dashboard URL uses the `rh-ai.apps.<cluster_domain>` format. If you upgrade from an earlier version of OpenShift AI, existing bookmarks for the dashboard, including legacy `rhods-dashboard` or `data-science-gateway`, will automatically redirect to the new `rh-ai` URL format. You must provide the new URL to all Red Hat OpenShift AI administrators and users.


## Verification

-   Confirm that you and your users can log in to OpenShift AI by using the instance URL.

    !!! note
        In the Red Hat OpenShift AI dashboard, users can view the list of the installed OpenShift AI components, their corresponding source \(upstream\) components, and the versions of the installed components, as described in *Viewing installed components*.


## Additional resources

-   [Viewing installed components](viewing-installed-components.md)
-   [Logging in to OpenShift AI](../develop/logging-in.md)
-   [Adding users to OpenShift AI user groups](../configure/adding-users-to-user-groups.md)
