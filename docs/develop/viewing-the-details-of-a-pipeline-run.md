---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# View pipeline run details {#viewing-the-details-of-a-pipeline-run}

To gain a clearer understanding of your pipeline runs, you can view the details of a previously triggered pipeline run, such as its graph, execution details, and run output.

## Prerequisites

-   You have logged in to Red Hat OpenShift AI.
-   You have previously created a project that is available and contains a pipeline server.
-   You have imported a pipeline to an active pipeline server.
-   You have previously triggered a pipeline run.

## Procedure

1.  From the OpenShift AI dashboard, click **Develop &amp; train** → **Pipelines** → **Runs**.

2.  On the **Runs** page, from the **Project** drop-down list, select the project that you want to view the details of a pipeline run for.

3.  On the **Runs** page, click the name of the run that you want to view the details of.

    The details page for the run opens.


## Verification

-   On the run details page, you can view the run graph, execution details, input parameters, step logs, and run output.
