---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# View registered model versions {#viewing-registered-model-versions}

You can view the details of model versions that are registered in OpenShift AI, such as the version metadata and deployment information.

## Prerequisites

-   You have logged in to Red Hat OpenShift AI.
-   An available model registry exists in your deployment, and contains at least 1 registered model.
-   You have access to the model registry that contains the model version that you want to view.

## Procedure

1.  From the OpenShift AI dashboard, click **AI hub** → **Models** → **Registry**.

2.  From the **Model registry** drop-down list, select the model registry that contains the model version that you want to view.

3.  Click the name of a model to view **Overview** tab on the model details page, which includes the latest model versions and deployments.

4.  On the **Versions** tab, you can view the registered versions of the model.

    Versions are sorted by their **Last modified** timestamp by default.

5.  Use the search bar to find a version in the list. You can filter with a keyword by default by entering a model name, description, or label. Alternatively, click the search bar drop-down list and select **Author** to filter by entering a model owner.

    Searching by keyword performs a search across the name, description, and labels of registered models and their versions.

6.  Click the name of a version to view the version details page.

7.  On the **Details** tab, you can view the **Version details** metadata, such as labels, description, custom properties, version ID, author, and last modified and registered timestamps. This also includes where the model is registered from, model location, and model format information.

    You can also click **Model details** to view non-version metadata, such as labels, description, owner, model ID, last modified and created timestamps, and custom properties.

8.  On the **Deployments** tab, you can view deployments initiated from the model registry for this version.

    1.  Click the name of a deployment to open its metrics page.

        For information about model metrics, see [Viewing performance metrics for a deployed model](../deploy/viewing-performance-metrics-for-deployed-model.md).


## Verification

-   You can view the details of registered model versions on the **Model registry** page.
