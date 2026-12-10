---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Log in to OpenShift AI {#logging-in}

After you install OpenShift AI, log in to the OpenShift AI dashboard so that you can set up your development and deployment environment.

## Prerequisites

-   OpenShift AI is installed on your OpenShift cluster. For information, see [Installation and deployment of OpenShift AI](../install/installing-and-deploying-openshift-ai.md).
-   You know the OpenShift AI identity provider and your login credentials.
    -   If you are a data scientist, data engineer, or ML engineer, your administrator must provide you with the OpenShift AI instance URL, for example:

        ```
        rh-ai.apps.example.abc.p1.openshiftapps.com
        ```

-   You have the latest version of one of the following supported browsers:
    -   Google Chrome
    -   Mozilla Firefox
    -   Safari

## Procedure

1.  Browse to the OpenShift AI instance URL and click **Log in with OpenShift**.

    -   If you have access to OpenShift, you can browse to the OpenShift web console and click the **Application Launcher** \(![The application launcher](../images/osd-app-launcher.png)\) → **Red Hat OpenShift AI**.
2.  Click the name of your identity provider, for example, `GitHub`,`Google`, or your company’s single sign-on method.

3.  Enter your credentials and click **Log in** \(or equivalent for your identity provider\).


## Verification

-   The OpenShift AI dashboard opens on the **Home** page.
