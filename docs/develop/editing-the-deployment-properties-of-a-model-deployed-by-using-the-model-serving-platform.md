---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Edit the deployment properties of a model deployed by using the model serving platform {#editing-the-deployment-properties-of-a-model-deployed-by-using-the-model-serving-platform}

You can edit the deployment properties of a deployed model version from a model registry. For example, you can change the deployment name, model framework, number of model server replicas, model server size, and source model location details.

## Prerequisites

-   You have logged in to Red Hat OpenShift AI.
-   An available model registry exists in your deployment, and contains at least 1 registered and deployed model version.
-   You have access to the model registry that contains the model version deployment that you want to edit.

## Procedure

1.  From the OpenShift AI dashboard, click **AI hub** → **Models** → **Registry**.

2.  From the **Model registry** drop-down list, select the model registry that contains the model deployment that you want to edit.

3.  In the **Model name** column, click the name of the model that contains the deployment that you want to edit.

    The details page for the model opens.

4.  Click the name of the model version with the deployment that you want to edit.

5.  Click **Deployments**

6.  Click the action menu \(**⋮**\) beside the model deployment that you want to edit.

7.  Click **Edit**.

8.  In the **Edit model** dialog, edit the model deployment properties:

    1.  In the **Model deployment name** field, enter a new, unique name for your model deployment.

    2.  From the **Model framework** list, select a different framework for your model.

        !!! note
            The **Model framework** list shows only the frameworks that are supported by the model serving runtime that you specified when you deployed your model.

    3.  In the **Number of model server replicas to deploy** field, specify a value.

    4.  From the **Model server size** list, select a value.

    5.  In the **Model route** section, select the **Make deployed models available through an external route** checkbox to make your deployed models available to external clients.

    6.  In the **Token authentication** section, select the **Require token authentication** checkbox to require token authentication for your model server. To finish configuring token authentication, perform the following actions:

        <div>

        1.  In the **Service account name** field, enter a service account name for which the token will be generated. The generated token is created and displayed in the **Token secret** field when the model server is configured.
        2.  To add an additional service account, click **Add a service account** and enter another service account name.

        </div>
    7.  Edit the connection by specifying an existing connection, or by creating a new connection.

    8.  Customize the runtime parameters in the **Configuration parameters** section:

        <div>

        1.  Modify the values in **Additional serving runtime arguments** to define how the deployed model behaves.
        2.  Modify the values in **Additional environment variables** to define variables in the model’s environment.

            The **Configuration parameters** section shows predefined serving runtime parameters, if any are available.

            !!! note
                Do not modify the port or model serving runtime arguments, because they require specific values to be set. Overwriting these parameters can cause the deployment to fail.

        </div>

    9.  Click **Redeploy**.


## Verification

-   The model redeploys and is displayed with updated details on the **Deployments** tab for the model version.
