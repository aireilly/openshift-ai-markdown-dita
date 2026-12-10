---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Navigate to the OpenShift AI dashboard {#t-fdt-navigating-to-the-dashboard}

You can access the OpenShift AI dashboard from the OpenShift console. From the dashboard, you can verify that the installed OpenShift AI version matches the version used in this tutorial.

## Procedure

1.  After you log in to the OpenShift console, click the application launcher icon on the header.

    ![OpenShift AI dashboard link](../images/t-fdt-ocp-console-ds-tile.png)

2.  Log in to the OpenShift AI dashboard by using your OpenShift credentials. OpenShift AI uses the same credentials as OpenShift for the dashboard, notebooks, and all other components.

    The OpenShift AI dashboard shows the **Home** page.

    !!! note
        You can navigate back to the OpenShift console by clicking the application launcher.

    ![OpenShift console link](../images/t-fdt-ds-console-ocp-tile.png)

    For now, stay in the OpenShift AI dashboard.

3.  Make sure that the version of this tutorial matches the OpenShift AI version on your cluster.

    Red Hat OpenShift AI 3.6 is the version described in this tutorial.

    To find the OpenShift AI version for your cluster:

    1.  In the top navigation bar of the OpenShift AI dashboard, next to your username, click the help icon \(![Help icon](../images/t-fdt-rhoai-help-icon.png)\) and then select **About**.

        The **About** page shows the installed version.

4.  Check the [Red Hat OpenShift AI Supported Configurations for 3.x](https://access.redhat.com/articles/rhoai-supported-configs-3.x) page to verify that your installed version is a supported version.

5.  If this version of the tutorial does not match the installed version, access the matching version of the tutorial:

    1.  Navigate to the [Red Hat OpenShift AI documentation page](https://docs.redhat.com/en/documentation/red_hat_openshift_ai_self-managed).

    2.  Select the matching version from the drop-down list.


## Next steps

[Create your project](t-fdt-setting-up-your-project.md)
