---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Enable custom images in OpenShift AI {#enabling-custom-images}

All OpenShift AI administrators can import custom workbench images, by default, by selecting the **Settings** → **Environment setup** → **Workbench images** navigation option in the OpenShift AI dashboard.

If the **Settings** → **Environment setup** → **Workbench images** option is not available, check the following settings, depending on which navigation element does not appear in the dashboard:

-   The **Settings** menu does not appear in the OpenShift AI navigation bar.

    The visibility of the OpenShift AI dashboard **Settings** menu is determined by your user permissions. By default, the **Settings** menu is available to OpenShift AI administration users \(users that are members of the `rhods-admins` group\). Users with the OpenShift `cluster-admin` role are automatically added to the `rhods-admins` group and are granted administrator access in OpenShift AI.

-   The **Workbench images** menu item does not appear under the **Settings** menu.

    The visibility of the **Workbench images** menu item is controlled in the dashboard configuration, by the value of the `dashboardConfig: disableBYONImageStream` option. It is set to **false** \(the **Workbench images** menu item is visible\) by default.

    You need OpenShift AI administrator permissions to edit the dashboard configuration.


## Additional resources

-   [Managing users and groups](set-up-user-access-and-identity.md)
-   [Customizing the dashboard](customizing-the-dashboard.md)
