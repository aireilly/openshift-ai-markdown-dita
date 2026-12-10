---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Delete an archived pipeline run {#deleting-an-archived-pipeline-run}

You can delete pipeline runs from the OpenShift AI run archive.

## Prerequisites

-   You have logged in to Red Hat OpenShift AI.
-   You have previously created a project that is available and has a pipeline server.
-   You have imported a pipeline to an active pipeline server.
-   You have previously archived a pipeline run.

## Procedure

1.  From the OpenShift AI dashboard, click **Develop &amp; train** → **Pipelines** → **Runs**.

2.  On the **Runs** page, from the **Project** drop-down list, select the project that you want to delete an archived pipeline run from.

3.  Click the **Archive** tab.

4.  Click the action menu \(**⋮**\) beside the pipeline run that you want to delete, and then click **Delete**.

5.  In the **Delete run?** dialog, enter the run name in the text field to confirm that you intend to delete it.

6.  Click **Delete**.


## Verification

-   The archived run that you deleted is no longer displayed on the **Archive** tab on the **Runs** page.
