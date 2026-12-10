---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Archive a pipeline run {#archiving-a-pipeline-run}

You can retain records of your pipeline runs by archiving them. If required, you can restore runs from your archive to reuse, or delete runs that are no longer required.

## Prerequisites

-   You have logged in to Red Hat OpenShift AI.
-   You have previously created a project that is available and has a pipeline server.
-   You have imported a pipeline to an active pipeline server.
-   You have previously executed a pipeline run that is available.

## Procedure

1.  From the OpenShift AI dashboard, click **Develop &amp; train** → **Experiments**.

2.  On the **Experiments** page, from the **Project** drop-down list, select the project that contains the pipeline experiment for the run that you want to archive.

3.  From the list of pipeline experiments, click the experiment that contains the pipeline run that you want to archive.

    The **Runs** page opens.

4.  On the **Runs** tab, click the action menu \(**⋮**\) beside the pipeline run that you want to archive, and then click **Archive**.

5.  In the **Archiving run** dialog, enter the run name in the text field to confirm that you intend to archive it.

6.  Click **Archive**.


## Verification

-   The archived run does not appear on the **Runs** tab, and instead is displayed on the **Archive** tab on the **Runs** page for the pipeline experiment.
