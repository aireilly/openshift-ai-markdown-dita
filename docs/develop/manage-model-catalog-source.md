---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Manage a model catalog source {#manage-model-catalog-source}

You can manage an existing model catalog source to update the source configuration or to change the model visibility settings. You can manage both the default catalog sources and sources that you have added.

## Prerequisites

-   You have logged in to the OpenShift AI dashboard as an administrator.

## Procedure

1.  In the OpenShift AI dashboard, click **Settings** → **Model resources and operations** → **Model catalog settings**.

2.  In the list of sources, find the source that you want to update, and click **Manage source**.

3.  Optional: Update the catalog source configuration:

    -   **Name**: Update the descriptive name for the catalog source.
    -   For a Hugging Face repository: In the **Allowed organization** field, update the Hugging Face organization name to sync models from, for example, `meta-llama` or `ibm-granite`.

        !!! note
            You must enter the organization name used in the Hugging Face URL slug, for example, `meta-llama`, and not the display name of Meta Llama.

    -   For a YAML file: In the **Upload a YAML file** field, drag and drop or upload your updated catalog YAML file. Alternatively, you can paste the contents of the YAML file into the text box.
4.  Optional: Update the model visibility settings to control which models are available to users:

    1.  Click **Model visibility**.

    2.  To include only specific models, enter one or more patterns in the **Include models** field.

        For example, `Llama*` only includes model names that start with `Llama`.

        !!! important
            For YAML sources, you must specify the full model name prefix including the organization. For Hugging Face sources, specify only the model name without the organization prefix.

    3.  To exclude specific models, enter one or more patterns in the **Exclude models** field.

        For example, `Llama-2*` excludes all Llama 2 models, or `*DeepSeek*` excludes all models that contain `DeepSeek` in the name.

    4.  Click **Preview** to view the available models based on your visibility settings.

        The preview shows which models are included and which are excluded based on your patterns.

5.  Optional: Select or clear the **Enable catalog source** option to enable or disable the source in the catalog.

6.  Click **Save** to apply your changes.


## Verification

1.  On the **Model catalog settings** page, verify that the updated catalog source shows the correct configuration.

    If you enabled the source, wait for the validation status to update to **Connected**.

2.  Click **AI hub** → **Models** → **Catalog**.
3.  Verify that the models from your updated catalog source reflect your changes:
    -   If the source has no label, click **Other models**.
    -   If the source has a label, click **&lt;your-label-name&gt; models**.
