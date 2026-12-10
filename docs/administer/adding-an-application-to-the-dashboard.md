---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Add an application to the dashboard {#adding-an-application-to-the-dashboard}

If you have installed an application in your OpenShift cluster, an OpenShift AI administrator can add a tile for that application to the OpenShift AI dashboard \(the **Applications** → **Enabled** page\) to make it accessible for OpenShift AI users.

## Prerequisites

-   You have OpenShift AI administrator privileges.
-   The `spec.dashboardConfig.enablement` dashboard configuration option is set to `true` \(the default\).

    For more information about setting dashboard configuration options, see [Customize the dashboard configuration](../configure/customizing-the-dashboard.md).


## Procedure

1.  Log in to the OpenShift console as an OpenShift AI administrator.

2.  In the **Administrator** perspective, click **Home** → **API Explorer**.

3.  In the search bar, enter `OdhApplication` to filter by kind.

4.  Click the `OdhApplication` custom resource \(CR\) to open the resource details page.

5.  From the **Project** list, select the OpenShift AI application namespace; the default is `redhat-ods-applications`.

6.  Click the **Instances** tab.

7.  Click **Create OdhApplication**.

8.  On the **Create OdhApplication** page, copy the following code and paste it into the YAML editor.

    ```yaml
    apiVersion: dashboard.opendatahub.io/v1
    kind: OdhApplication
    metadata:
      name: examplename
      namespace: redhat-ods-applications
      labels:
        app: odh-dashboard
        app.kubernetes.io/part-of: odh-dashboard
    spec:
      enable:
        validationConfigMap: examplename-enable
      img: >-
        <svg width="24" height="25" viewBox="0 0 24 25" fill="none" xmlns="http://www.w3.org/2000/svg">
        <path d="path data" fill="#ee0000"/>
        </svg>
      getStartedLink: 'https://example.org/docs/quickstart.html'
      route: exampleroutename
      routeNamespace: examplenamespace
      displayName: Example Name
      kfdefApplications: []
      support: third party support
      csvName: ''
      provider: example
      docsLink: 'https://example.org/docs/index.html'
      quickStart: ''
      getStartedMarkDown: >-
        # Example
    
        Enter text for the information panel.
    
      description: >-
        Enter summary text for the tile.
      category: Self-managed | Partner managed | Red Hat managed
    ```

9.  Modify the parameters in the code for your application.

    !!! tip
        To see example YAML files, click **Home** → **API Explorer**, select `OdhApplication`, click the **Instances** tab, select an instance, and then click the **YAML** tab.

10. Click **Create**. The application details page opens.

11. Log in to OpenShift AI.

12. In the left menu, click **Applications** → **Explore**.

13. Locate the new tile for your application and click it.

14. In the information pane for the application, click **Enable**.


## Verification

-   In the left menu of the OpenShift AI dashboard, click **Applications** → **Enabled** and verify that your application is available.
