---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Create a pipeline experiment {#creating-a-pipeline-experiment}

Pipeline experiments are workspaces where you can try different configurations of your pipelines. You can also use experiments to organize your pipeline runs into logical groups. Pipeline experiments contain pipeline runs, including recurring runs.

## Prerequisites

-   You have logged in to Red Hat OpenShift AI.
-   You have previously created a project that is available and contains a configured pipeline server.
-   You have imported a pipeline to an active pipeline server.

## Procedure

1.  From the OpenShift AI dashboard, click **Develop &amp; train** → **Experiments**.

2.  On the **Experiments** page, from the **Project** drop-down list, select the project to create the pipeline experiment in.

3.  Click **Create experiment**.

4.  In the **Create experiment** dialog, configure the pipeline experiment:

    1.  In the **Experiment name** field, enter a name for the pipeline experiment.

    2.  In the **Description** field, enter a description for the pipeline experiment.

    3.  Click **Create experiment**.


## Verification

-   The pipeline experiment that you created is displayed on the **Experiments** tab.
