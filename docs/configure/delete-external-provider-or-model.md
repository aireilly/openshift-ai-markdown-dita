---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Delete an external provider or model registration {#delete-external-provider-or-model}

Delete an external provider or model registration in the dashboard, then verify the resource and related MaaS visibility.

## Prerequisites

-   You have selected the target project and have permission to delete the relevant `ExternalProvider` or `ExternalModel` resource.
-   An existing external provider or external model is visible in the target project.
-   You have identified the registration to remove and any dependent external models.
-   You know whether the model is registered with MaaS and understand that deleting an external model removes its companion `MaaSModelRef`.
-   You know that deleting a provider or model does not delete its credential Secret and have a plan to manage the Secret separately.

## About this task

The dashboard provides separate views for external providers and external models. Provider connection settings and model mapping settings are separate resource concerns, even when the dashboard presents them together. A provider can be referenced by more than one model, so inspect dependencies before removing it.

!!! warning
    Deleting an external model removes its companion `MaaSModelRef` and makes the model unavailable through MaaS. Deleting a provider can make every model that references it unavailable.

## Procedure

1.  In the \{productname-short\} dashboard, click **AI hub** -&gt; **Models** -&gt; **Deployments**, and click the **External models** tab. From the **Project** list, select the target project.

2.  Choose the resource to delete.

    1.  To delete an external model, open the model, click **Delete**, and review the deletion warning.

    2.  To delete an external provider, click **View external providers**, click the kebab menu in the provider row, and click **Delete**.


    Before continuing, verify the resource name, provider relationship, current status, and whether the model is registered with MaaS.

3.  Review provider dependencies before confirming a provider deletion.

    Review every external model that references the provider. Update or delete those model registrations before deleting the provider if they must remain available.

4.  Confirm the deletion when prompted.

    For an external model, the dashboard deletes the model and its companion `MaaSModelRef`. For an external provider, the dashboard deletes the provider but does not delete its credential Secret. Manage the Secret separately when it is no longer needed.

5.  Verify that the dashboard entry and related MaaS visibility have been updated.

    Refresh the relevant view. Use the CLI to inspect the resource and any related model reference:

    ```
    $ oc get externalproviders.inference.opendatahub.io <provider-name> -n <namespace>
    $ oc get externalmodels.inference.opendatahub.io <model-name> -n <namespace>
    $ oc get maasmodelref <model-ref-name> -n <namespace>
    ```

    Confirm that the deleted resource is absent. For an external model, confirm that its companion `MaaSModelRef` is also absent and that the model no longer appears in the MaaS model list.

    The registration is absent, and any related MaaS model-reference state reflects the deletion.


## Verification

The selected provider or model registration is deleted. Any subscription or authorization-policy changes required after deletion must be handled in their separate workflows.
