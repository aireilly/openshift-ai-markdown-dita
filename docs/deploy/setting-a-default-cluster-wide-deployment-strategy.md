---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Set a default cluster-wide deployment strategy {#setting-a-default-cluster-wide-deployment-strategy}

You can set a default deployment strategy for new model deployments across the cluster.

## Prerequisites

-   You have logged in to OpenShift AI as a user with OpenShift AI administrator privileges.
-   You have enabled model serving on your cluster.

## Procedure

1.  In the dashboard, navigate to **Settings** → **Cluster settings**.

2.  Click on the **General settings** tab.

3.  Scroll down to the **Model deployment options** section.

4.  In the **Default deployment strategy**, select the desired cluster default:

    -   **Rolling update**
    -   **Recreate**
5.  Click **Save changes** at the bottom of the page.


## Verification

-   Follow the instructions to deploy a new model as described in [Deploying models on the model serving platform](deploying-models-on-the-model-serving-platform.md).
-   In the **Advanced settings** page of the deployment wizard, locate the **Deployment strategy** section.
-   The preselected deployment strategy should match the new default you configured.
