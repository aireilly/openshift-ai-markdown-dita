---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Deploy a model version from a model registry {#deploying-a-model-version-from-a-model-registry}

You can deploy a version of a registered model directly from a model registry.

## Prerequisites

-   An available model registry exists in your deployment, and contains at least one registered model.
-   To deploy a model version by using the model serving platform, you have fulfilled the prerequisites described in [Deploying models on the model serving platform](../deploy/deploying-models-on-the-model-serving-platform.md).

## Procedure

1.  From the OpenShift AI dashboard, click **AI hub** → **Models** → **Registry**.

2.  From the **Model registry** list, select the model registry from which you want to deploy a model version.

3.  In the **Model name** column, click the name of the model that contains the version that you want to deploy.

    The details page for the model version opens.

4.  Click the action menu \(**⋮**\) beside the model version that you want to deploy.

5.  Click **Deploy** for the model version.

6.  In the **Deploy model** dialog, configure properties for deploying the model:

    1.  From the **Project** list, select a target project.

        When you select a project, OpenShift AI scans through the connections to that project and checks if any match the connections that the model was registered with.

        If there is a single matching connection, this is autoselected. If there are multiple matching connections, these are displayed next in the **Connection** list.

        If there are no matching connections, you can go straight to the deployment wizard, without selecting a connection, and the model location data will be autofilled as a new connection.

    2.  When there are multiple matching connections, from the **Connection** list, select the connection that you want to use when deploying the model.

        The deployment wizard is autofilled with the details for your selected connection. If you selected a connection or one was autoselected, you can change the connection or create a new one in the next steps.

    3.  Click **Deploy**.

        This displays the deployment wizard.

7.  On the **Model details** page, provide information about the model:

    1.  From the **Model location** list, specify where your model is stored and complete the appropriate details for your connection. For a matching connection selected in the **Deploy model** dialog, the details are autofilled. Alternatively, you can create a new connection.

        For more information about connections, see [Add a connection to your project](adding-a-connection-to-your-project.md).

    2.  Optional: In the **Model deployment name** field, enter a unique name for your model deployment. This field is autofilled with a value that contains the model name by default.

        This will be the name of the inference service that is created when the model is deployed.

8.  Click **Next**.

9.  On the **Model deployment** and **Advanced settings** pages, configure the remaining properties for deploying your model, as described in [Deploying models on the model serving platform](../deploy/deploying-models-on-the-model-serving-platform.md).

10. On the **Review** page, review the settings that you have selected before deploying the model.

11. Click **Deploy**.


## Verification

-   The model deployment is displayed on the **AI hub** → **Models** → **Deployments** page.
-   The model deployment is displayed in the **Latest deployments** section of the model details page.
-   The model version is displayed on the **Deployments** tab for the model.
-   You can edit the model version deployment by clicking the action menu \(**⋮**\) beside it, and then clicking **Edit**.
-   You can delete the model version deployment by clicking the action menu \(**⋮**\) beside it, and then clicking **Delete**.
