---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Hide and show pre-installed workbench images {#hiding-and-showing-preinstalled-workbench-images}

To prevent data scientists from selecting workbench images that are not applicable to your environment, you can disable individual pre-installed images.

## Prerequisites

-   You have logged in to OpenShift AI as a user with OpenShift AI administrator privileges.
-   The **Settings** → **Environment setup** → **Workbench images** dashboard navigation menu item is enabled, as described in [Enabling custom workbench images in OpenShift AI](enabling-custom-images.md).

## About this task

Disabling an image does not affect existing workbenches, and visibility settings persist across OpenShift AI operator upgrades.

## Procedure

1.  From the OpenShift AI dashboard, click **Settings** → **Environment setup** → **Workbench images**.

2.  To hide a pre-installed image, click the toggle in the **Enable** column for that image.

3.  To show a previously hidden image, click the toggle in the **Enable** column for that image.


## Verification

-   The disabled image is marked as disabled in the **Enable** column on the **Workbench images** page.
-   When creating a new workbench, the disabled image does not appear in the **Image selection** list.
-   Optional: Use the **Enabled** filter set to **Disabled** to confirm the image is in the disabled list.

## Additional resources

-   [Import a custom workbench image](importing-a-custom-workbench-image.md)
-   [Enabling custom workbench images in OpenShift AI](enabling-custom-images.md)
