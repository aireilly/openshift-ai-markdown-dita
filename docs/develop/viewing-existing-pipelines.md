---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# View existing pipelines {#viewing-existing-pipelines}

You can view the details of pipelines that you have imported to Red Hat OpenShift AI, such as the pipeline’s last run, when it was created, the pipeline’s executed runs, and details of any associated pipeline versions.

## Prerequisites

-   You have logged in to Red Hat OpenShift AI.
-   You have previously created a project that is available and contains a pipeline server.
-   You have imported a pipeline to an active pipeline server.
-   Existing pipelines are available.

## Procedure

1.  From the OpenShift AI dashboard, click **Develop &amp; train** → **Pipelines** → **Pipeline definitions**.

2.  On the **Pipeline definitions** page, from the **Project** drop-down list, select the project that contains the pipelines that you want to view.

3.  Optional: Click **Expand** \(![rhoai expand icon](../images/rhoai-expand-icon.png)\) on the row of a pipeline to view its pipeline versions.


## Verification

-   A list of pipelines is displayed on the **Pipeline definitions** page.
