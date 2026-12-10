---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Update an external provider or model registration {#edit-external-provider-or-model}

Update an external provider or model registration in the dashboard, then verify that the resources remain ready for MaaS governance.

## Prerequisites

-   You have selected the target project and have permission to update the relevant `ExternalProvider` or `ExternalModel` resource.
-   An existing external provider or external model is visible in the target project.
-   You have identified the replacement provider type, endpoint hostname, target model ID, API format, request path, provider reference, or provider-specific configuration required.
-   You have an eligible credential Secret, or the provider credential and Secret name needed to update the provider.
-   Models-as-a-Service is deployed if you intend to register the model with MaaS.

## About this task

The dashboard provides separate pages for external providers and external models. Use the **External models** view to select the provider or model that you want to update. Provider connection settings and model mapping settings are separate resource concerns, even when the dashboard presents them together. For field descriptions, see [External provider and model fields in the dashboard](external-provider-and-model-fields.md).

## Procedure

1.  In the \{productname-short\} dashboard, click **AI hub** -&gt; **Models** -&gt; **Deployments**, and click the **External models** tab. From the **Project** list, select the target project. To edit a provider, click **View external providers**, click the kebab menu in the provider row, and click **Edit**. To edit a model, open the model from the external models list.

    Confirm the resource identity and compare the visible provider, model, endpoint, status, and credential-reference values with the resource you intend to change.

2.  Update the provider fields when the provider connection has changed.

    Update the **Provider type**, **Endpoint**, **Authentication type**, **Secret**, or provider-specific configuration as needed.

3.  Update the model fields when the model mapping has changed.

    Update the display name, description, **Model ID**, **API format**, provider reference, **Path**, configuration values, or routing weight. A weight of `0` disables a provider reference without removing it.

4.  Submit the update by clicking **Save changes**.

    The dashboard updates the `ExternalProvider` or `ExternalModel`. When you update an external model, the dashboard also synchronizes its companion `MaaSModelRef`.

5.  Verify the updated resource state and model availability.

    Confirm that the dashboard shows the updated values and current reconciliation state. Use the underlying resource checks when needed:

    ```
    $ oc get externalproviders.inference.opendatahub.io <provider-name> -n <namespace>
    $ oc get externalmodels.inference.opendatahub.io <model-name> -n <namespace>
    $ oc get maasmodelref <model-ref-name> -n <namespace>
    ```

    For a registered model, also check the `MaaSModelRef` status and the MaaS model list. An update can leave the model pending until the controller reconciles the resource.

    The edited values are visible in the resources and the provider or model reports the expected current status.


## Verification

The supported provider or model registration is updated without exposing credential values. Subscription and authorization behavior remains governed by the separate MaaS resources.
