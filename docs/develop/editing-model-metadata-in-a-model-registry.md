---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Edit model metadata in a model registry {#editing-model-metadata-in-a-model-registry}

You can edit the metadata of models registered in OpenShift AI, such as the model description, labels, and custom properties. Editing model metadata affects all versions of the model.

## Prerequisites

-   You have logged in to Red Hat OpenShift AI.
-   An available model registry exists in your deployment, and contains at least 1 registered model.
-   You have access to the model registry that contains the model that you want to edit.

## Procedure

1.  From the OpenShift AI dashboard, click **AI hub** → **Models** → **Registry**.

2.  From the **Model registry** drop-down list, select the model registry that contains the model that you want to edit.

3.  The **Model registry** page provides a high-level view of registered models, including the model name, latest version, deployments, labels, last modified timestamp, and owner of each model.

4.  Click the name of a model to view the model details page.

5.  On the **Overview** tab, you can edit metadata for the model.

    1.  In the **Labels** section, click **Edit** to edit the labels of the model, for example, `text-to-text`.

    2.  In the **Description** section, click **Edit** to edit the description of the model.

    3.  In the **Properties** section, click **Add property** to add a new property to the model, for example, **Key**: `license`, **Value**: `apache`.

        !!! tip
            If you enter any property value as a URL, this is displayed as a clickable link in the **Properties** section, for example: [https://www.apache.org/licenses/LICENSE-2.0](https://www.apache.org/licenses/LICENSE-2.0).

        1.  To edit an existing property, click the action menu \(**⋮**\) beside the property, and then click **Edit**.
        2.  To delete a property, click the action menu \(**⋮**\) beside the property, and then click **Delete**.

## Verification

-   You can view the updated metadata on the details page for the model.
