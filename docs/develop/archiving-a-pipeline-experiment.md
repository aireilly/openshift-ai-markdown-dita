---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Archive a pipeline experiment {#archiving-a-pipeline-experiment}

You can archive pipeline experiments to retain records for future reference, and restore an archived experiment at any time. Deleting an experiment is a separate action.

## Prerequisites

-   You have logged in to Red Hat OpenShift AI.
-   You have previously created a project that is available and has a pipeline server.
-   You have imported a pipeline to an active pipeline server.
-   A pipeline experiment is available to archive.

## Procedure

1.  From the OpenShift AI dashboard, click **Develop &amp; train** → **Experiments**.

2.  On the **Experiments** page, from the **Project** drop-down list, select the project that contains the pipeline experiment that you want to archive.

3.  Click the action menu \(**⋮**\) beside the pipeline experiment that you want to archive, and then click **Archive**.

4.  In the **Archiving experiment** dialog, enter the pipeline experiment name in the text field to confirm that you intend to archive it.

5.  Click **Archive**.


## Verification

-   The archived pipeline experiment does not appear on the **Experiments** tab, and instead is displayed on the **Archive** tab on the **Experiments** page for the pipeline experiment.
