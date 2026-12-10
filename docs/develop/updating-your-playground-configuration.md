---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Update your playground configuration {#updating-your-playground-configuration}

You can update the configuration of your playground instance to add new models, re-register models that were stopped, or change the existing configuration.

## Prerequisites

-   You have configured a playground for your project.

## About this task

!!! note
    Updating the playground configuration preserves the vector store and any previously uploaded document embeddings.

## Procedure

1.  From the OpenShift AI dashboard, click **Gen AI studio** → **Playground**.

2.  Select the project containing your model deployment from the **Project** dropdown list.

3.  In the upper-right corner of your playground, click the action menu \(⋮\) and select **Update configuration**.

4.  On the configuration screen, select or clear the checkboxes for the models you want to make available.

5.  Click **Update**.


## Verification

-   The playground configuration is updated with a new selection of models.
