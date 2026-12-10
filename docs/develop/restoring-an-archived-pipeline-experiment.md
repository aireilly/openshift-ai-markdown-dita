---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Restore an archived pipeline experiment {#restoring-an-archived-pipeline-experiment}

You can restore an archived pipeline experiment to the active state.

## Prerequisites

-   You have logged in to Red Hat OpenShift AI.
-   You have previously created a project that is available and has a pipeline server.
-   An archived pipeline experiment exists in your project.

## Procedure

1.  From the OpenShift AI dashboard, click **Develop &amp; train** → **Experiments**.

2.  On the **Experiments** page, from the **Project** drop-down list, select the project that contains the archived pipeline experiment that you want to restore.

3.  Click the **Archive** tab.

4.  Click the action menu \(**⋮**\) beside the pipeline experiment that you want to restore, and then click **Restore**.

5.  In the **Restore experiment** dialog, click **Restore**.


## Verification

-   The restored pipeline experiment is displayed on the **Experiments** tab on the **Experiments** page.
