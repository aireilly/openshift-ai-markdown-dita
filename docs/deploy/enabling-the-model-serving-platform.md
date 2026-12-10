---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Enable the model serving platform {#enabling-the-model-serving-platform}

When you have installed KServe, you can use the Red Hat OpenShift AI dashboard to enable the model serving platform. You can also use the dashboard to enable model-serving runtimes for the platform.

## Prerequisites

-   You have logged in to OpenShift AI as a user with OpenShift AI administrator privileges.
-   You have installed KServe.

## Procedure

1.  Enable the model serving platform as follows:

    1.  In the left menu, click **Settings** → **Cluster settings** → **General settings**.

    2.  Locate the **Model serving platforms** section.

    3.  To enable the model serving platform for projects, select the **Model serving platform** checkbox.

    4.  Click **Save changes**.

2.  Enable preinstalled runtimes for the model serving platform as follows:

    1.  In the left menu of the OpenShift AI dashboard, click **Settings** → **Model resources and operations** → **Serving runtimes**.

        The **Serving runtimes** page shows preinstalled runtimes and any custom runtimes that you have added.

        For more information about preinstalled runtimes, see [Supported runtimes](supported-model-serving-runtimes.md).

    2.  Set the runtime that you want to use to **Enabled**.

        The model serving platform is now available for model deployments.
