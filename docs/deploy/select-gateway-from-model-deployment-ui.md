---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Select gateways from the model deployment wizard {#select-gateway-from-model-deployment-ui}

Pick one or more gateways for an `LLMInferenceService` model when you deploy it from the dashboard.

## Prerequisites

-   You have enabled distributed inference as described in [Enabling distributed inference](enabling-distributed-inference.dita).
-   The **Gateway** field is shown in the wizard. It is shown by default. For more information, see [Show the Gateway field in the model deployment wizard](enable-gateway-discovery-in-dashboard.md).
-   You have permission to create `LLMInferenceService` resources in your namespace.
-   At least one gateway has a listener that takes routes from your namespace.
-   You have a model stored in S3-compatible storage, a persistent volume claim \(PVC\), or an OCI container registry or accessible through a URI.

## About this task

You can pick the shared `openshift-ai-inference` gateway, a gateway in your own namespace, or both.

## Procedure

1.  Log in to the OpenShift AI dashboard.

2.  In the navigation menu, click **AI hub**.

3.  Click the name of the project that you want to deploy a model in.

4.  Click **Deploy model**.

5.  Configure the model deployment properties as required for your model. For more information, see *Deploying models on the single-model serving platform*.

6.  In the **Advanced settings** step, find the **Gateway** field.

7.  Optional: Click **Select gateways**, then select each gateway that you want to use.

    Each option shows as `<gateway_name> | <gateway_namespace>`. Each gateway that you pick shows as a chip in the field. To remove a gateway, clear it in the list.

    If you pick no gateway, the model uses the default gateway, `openshift-ai-inference` in the `openshift-ingress` namespace.

8.  Click **Next**.

9.  On the review step, check the gateways under **Advanced settings**.

    The review lists **Gateway** for one pick, or **Gateways** for more than one. With no pick, the review shows no gateway entry.

10. Click **Deploy model**.


## Verification

1.  On the **Deployments** tab, check that the `LLMInferenceService` has a checkmark in the **Status** column.

2.  Check the gateway references of the model by running the following command:

    ```bash
    $ oc get llminferenceservices <llmisvc_name> -n <namespace> -o jsonpath='{.spec.router.gateway}'
    ```

    where:

    `<llmisvc_name>`
    :   Specifies the name of your `LLMInferenceService`.

    `<namespace>`
    :   Specifies the project namespace where you deployed the model.

    The output lists one `name` and `namespace` entry under `refs` for each gateway that you picked. If you picked no gateway, the output is `{}`.

    **Example output**

    ```json
    {"refs":[{"name":"openshift-ai-inference","namespace":"openshift-ingress"},{"name":"internal-gateway","namespace":"my-project"}]}
    ```


## Troubleshooting {.section .tasktroubleshooting}

The **Gateway** field is disabled and shows "No Gateways found. Make sure Gateway resources are created and configured"
:   No gateway is open to your namespace. Check both of the following:

    -   **Check RBAC permissions**: You might not have permission to create `LLMInferenceService` resources in your namespace. In this case, the list is empty with no error. Ask your cluster admin to check your RBAC permissions.
    -   **Check listener configuration**: No gateway might take routes from your namespace. Check that at least one gateway has a listener whose `allowedRoutes.namespaces` includes your namespace.

The field shows "Unable to fetch resources. Contact your administrator to ensure that the model-serving-api service is accessible."
:   The dashboard cannot reach the `model-serving-api` service that lists gateways. Ask your admin to check the service. You can still set gateways in YAML. For more information, see [Select gateways by using YAML](select-gateway-yaml.md).

With **Subscribed users** picked, the field is locked and shows "The MaaS gateway could not be found. Contact your administrator, or deploy this model for project members instead."
:   The `maas-default-gateway` gateway in `openshift-ingress` is missing, or your project cannot use it. Ask your admin to check the MaaS gateway, or pick **Project members** in the **Users** section.
