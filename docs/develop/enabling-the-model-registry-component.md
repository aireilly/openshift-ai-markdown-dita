---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Enable the model registry component {#enabling-the-model-registry-component}

Before data scientists and AI engineers in your organization can work with the model registry and model catalog, you must ensure that the `modelregistry` component is enabled in OpenShift AI.

## Prerequisites

-   You have cluster administrator privileges for your OpenShift cluster.
-   You have access to the data science cluster.
-   You have installed the Red Hat OpenShift AI Operator on your OpenShift cluster.
-   You have sufficient resources. For more information about the minimum resources required to use OpenShift AI, see [Installation and deployment of OpenShift AI](../install/installing-and-deploying-openshift-ai.md) \(for disconnected environments, see [Deploy OpenShift AI in a disconnected environment](../install/deploying-openshift-ai-in-a-disconnected-environment.md)\).

## About this task

!!! note
    The `modelregistry` component is enabled by default in a new OpenShift AI <ph conref="../shared/variables.dita#variables/product-version"/> installation. However, if the model registry was not enabled in a previous version of OpenShift AI, you must enable this component after upgrading to OpenShift AI <ph conref="../shared/variables.dita#variables/product-version"/>.

## Procedure

1.  Log in to the OpenShift web console as a cluster administrator.

2.  Go to the **Installed Operators** page. The navigation path depends on your OpenShift version:

    -   On OpenShift 4.20 and later, click **Ecosystem** → **Installed Operators**.
    -   On OpenShift 4.19, click **Operators** → **Installed Operators**.
3.  Search for the **Red Hat OpenShift AI Operator**, and then click the Operator name to open the Operator details page.

4.  Click the **Data Science Cluster** tab.

5.  Click the default instance name \(for example, **default-dsc**\) to open the instance details page.

6.  Click the **YAML** tab to show the instance specifications.

7.  Find the `spec.components` section, and then add or update it to include the following `modelregistry` component entry, with the `managementState` field set to `Managed`, and the `registriesNamespace` field set to `rhoai-model-registries`:

    ```
     modelregistry:
        managementState: Managed
        registriesNamespace: rhoai-model-registries
    ```

8.  Click **Save**.


## Verification

-   Confirm that the model registry namespace was created successfully:
    1.  In the OpenShift console, click **Home** → **Projects**.
    2.  Confirm that the `rhoai-model-registries` namespace is displayed in the **Projects** drop-down list.
-   Check the status of the **model-registry-operator-controller-manager** pod:
    1.  In the OpenShift console, from the **Project** list, select **redhat-ods-applications**.
    2.  Click **Workloads** → **Deployments**.
    3.  Search for the **model-registry-operator-controller-manager** deployment.
    4.  Check the status:
        1.  Click the deployment name to open the deployment details page.
        2.  Click the **Pods** tab.
        3.  View the pod status.

            When the status of the **model-registry-operator-controller-manager-_&lt;pod-id&gt;_** pod is **Running**, the pod is ready to use.


## Next steps

OpenShift AI administrators can create, delete, and manage permissions for model registries. For more information, see [Managing model registries](manage-model-registries.md).
