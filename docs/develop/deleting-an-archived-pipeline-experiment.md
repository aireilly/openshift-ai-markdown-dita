---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Delete an archived pipeline experiment {#deleting-an-archived-pipeline-experiment}

You can delete pipeline experiments from the OpenShift AI experiment archive.

## Prerequisites

-   You have logged in to Red Hat OpenShift AI.
-   You have previously created a project that is available and contains a configured pipeline server.
-   You have imported a pipeline to an active pipeline server.
-   A pipeline experiment is available in the pipeline archive.

## Procedure

1.  From the OpenShift AI dashboard, click **Develop &amp; train** → **Experiments**.

2.  On the **Experiments** page, from the **Project** drop-down list, select the project that contains the archived pipeline experiment that you want to delete.

3.  Click the **Archive** tab.

4.  Click the action menu \(**⋮**\) beside the pipeline experiment that you want to delete, and then click **Delete**.

5.  In the **Delete experiment?** dialog, enter the pipeline experiment name in the text field to confirm that you intend to delete it.

6.  Click **Delete**.


## Verification

-   The pipeline experiment that you deleted is no longer displayed on the **Archive** tab on the **Experiments** page.
