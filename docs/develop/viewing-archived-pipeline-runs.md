---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# View archived pipeline runs {#viewing-archived-pipeline-runs}

You can view a list of pipeline runs that you have archived. You can view details for your archived pipeline runs, such as the pipeline version, run status, duration, and execution start date.

## Prerequisites

-   You have logged in to Red Hat OpenShift AI.
-   You have previously created a project that is available and has a pipeline server.
-   You have imported a pipeline to an active pipeline server.
-   An archived pipeline run exists.

## Procedure

1.  From the OpenShift AI dashboard, click **Develop &amp; train** → **Experiments**.

2.  On the **Experiments** page, from the **Project** drop-down list, select the project that contains the pipeline experiment for the archived pipeline runs that you want to view.

3.  From the list of pipeline experiments, click the experiment that contains the archived pipeline runs that you want to view.

4.  On the **Runs** page, click the **Archive** tab.


## Verification

-   A list of archived runs is displayed on the **Archive** tab on the **Runs** page for the pipeline experiment.
