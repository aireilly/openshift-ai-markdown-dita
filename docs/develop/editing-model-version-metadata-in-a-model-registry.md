---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Edit model version metadata in a model registry {#editing-model-version-metadata-in-a-model-registry}

You can edit the metadata of model versions that are registered in OpenShift AI, such as the version’s description, labels, and custom properties. Editing model version metadata affects that model version only.

## Prerequisites

-   You have logged in to Red Hat OpenShift AI.
-   An available model registry exists in your deployment, and contains at least 1 registered model.
-   You have access to the model registry that contains the model version that you want to edit.

## Procedure

1.  From the OpenShift AI dashboard, click **AI hub** → **Models** → **Registry**.

2.  From the **Model registry** drop-down list, select the model registry that contains the model version that you want to edit.

3.  Click the name of a model to view the model details page.

4.  Click the **Versions** tab to view the available model versions.

5.  Click a version name to view the version details page.

6.  In the **Version details** section, you can edit the version metadata.

    1.  In the **Labels** section, click **Edit** to edit the labels of the version, for example, `text-to-text`.

    2.  In the **Description** section, click **Edit** to edit the description of the version.

    3.  In the **Properties** section, click **Add property** to add a new property to the version, for example, **Key**: `license`, **Value**: `apache`.

        !!! tip
            If you enter any property value as a URL, this is displayed as a clickable link in the **Properties** section, for example: [https://www.apache.org/licenses/LICENSE-2.0](https://www.apache.org/licenses/LICENSE-2.0).

        1.  To edit an existing property, click the action menu \(**⋮**\) beside the property, and then click **Edit**.
        2.  To delete a property, click the action menu \(**⋮**\) beside the property, and then click **Delete**.
    4.  In the **Model format** section, click **Edit** to edit the format of the model version, for example, `ONNX`.

    5.  In the **Model format version** section, click **Edit** to edit the format version of the model version.


## Verification

-   You can view the updated metadata on the details page for the model version.
