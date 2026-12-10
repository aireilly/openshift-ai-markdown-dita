---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Edit gateway selections for an LLMInferenceService {#edit-gateway-selections-for-an-llminferenceservice}

Add or remove gateways for a deployed `LLMInferenceService` model in the wizard. The wizard keeps each gateway until you change it.

## Prerequisites

-   You have deployed an `LLMInferenceService` model.
-   You have permission to edit `LLMInferenceService` resources in the project.

## About this task

You can edit models that you deployed in the wizard or in YAML. This includes models with one gateway from the 3.4 and 3.5 Technology Preview. The wizard loads each gateway reference that has both a `name` and a `namespace`. If you edit other fields and leave the **Gateway** field as it is, the wizard saves the same gateways.

!!! important
    If a gateway reference sets the `sectionName` field, or has no `namespace`, the wizard does not keep it. When you save, the wizard removes the `sectionName` value and drops any reference that has no `namespace`. To keep these values, edit the model in YAML. For more information, see [Select gateways by using YAML](select-gateway-yaml.md).

## Procedure

1.  Log in to the OpenShift AI dashboard.

2.  In the navigation menu, click **AI hub** &gt; **Models**, then click the **Deployments** tab.

3.  Click the action menu \(⋮\) next to the model, then click **Edit**.

    The edit wizard opens.

4.  In the **Advanced settings** step, review the gateways in the **Gateway** field.

    A red chip marks a gateway that the wizard can no longer find. The gateway might be gone or have a new name. Or its listener might no longer take routes from your namespace.

    The field then shows a warning: "One or more selected gateways could not be found. Deselect the missing gateways, or contact your administrator for help."

5.  Change the gateways:

    1.  To add a gateway, click the field and select the gateway.

    2.  To remove a gateway, clear it in the list.

    3.  To keep the gateways as they are, make no change.


    If you clear all gateways, the model uses the default gateway, `openshift-ai-inference` in the `openshift-ingress` namespace.

6.  Click **Next**, and check the gateways on the review step.

7.  Click **Update deployment**.


## Verification

-   Check that the gateway references of the model match your picks by running the following command:

    ```bash
    $ oc get llminferenceservices <llmisvc_name> -n <namespace> -o jsonpath='{.spec.router.gateway}'
    ```

    where:

    `<llmisvc_name>`
    :   Specifies the name of your `LLMInferenceService`.

    `<namespace>`
    :   Specifies the project namespace of the model.

    The output lists one `name` and `namespace` entry under `refs` for each gateway. If you cleared all gateways, the output is `{}`.
