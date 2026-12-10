---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Delete a pipeline server {#deleting-a-pipeline-server}

After you have finished running your AI pipelines, you can delete the pipeline server. Deleting a pipeline server automatically deletes all of its associated pipelines, pipeline versions, and runs.

## Prerequisites

-   You have logged in to Red Hat OpenShift AI.
-   You have previously created a project that is available and contains a pipeline server.

## Procedure

1.  From the OpenShift AI dashboard, click **Develop &amp; train** → **Pipelines** → **Pipeline definitions**.

2.  On the **Pipeline definitions** page, from the **Project** drop-down list, select the project that contains the pipeline server that you want to delete.

3.  From the **Pipeline server actions** list, select **Delete pipeline server**.

4.  In the **Delete pipeline server** dialog, enter the name of the pipeline server in the text field to confirm that you intend to delete it.

5.  Click **Delete**.


## Verification

-   Pipelines previously assigned to the deleted pipeline server no longer appear on the **Pipeline definitions** page for the relevant project.
-   Pipeline runs previously assigned to the deleted pipeline server no longer appear on the **Runs** page for the relevant project.
