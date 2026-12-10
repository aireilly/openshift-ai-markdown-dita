---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Access the authentication token for a deployed model {#accessing-authentication-token-for-deployed-model}

If you secured your model inference endpoint by enabling token authentication, you must know how to access your authentication token so that you can specify it in your inference requests.

## Prerequisites

-   You have logged in to Red Hat OpenShift AI.
-   You have deployed a model by using the model serving platform.

## Procedure

1.  From the OpenShift AI dashboard, click **Projects**.

    The **Projects** page opens.

2.  Click the name of the project that contains your deployed model.

    A project details page opens.

3.  Click the **Deployments** tab.

4.  In the **Deployments** list, expand the section for your model.

    Your authentication token is shown in the **Token authentication** section, in the **Token secret** field.

5.  Optional: To copy the authentication token for use in an inference request, click the **Copy** button \(![osd copy](../images/osd-copy.png)\) next to the token value.
