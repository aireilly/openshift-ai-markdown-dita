---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Enable the TrustyAI component {#enabling-trustyai-component}

To allow your data scientists to use model monitoring with TrustyAI, you must enable the TrustyAI component in OpenShift AI.

## Prerequisites

-   You have cluster administrator privileges for your OpenShift cluster.
-   You have access to the data science cluster.
-   You have installed Red Hat OpenShift AI.

## Procedure

1.  Log in to the OpenShift web console as a cluster administrator.

2.  Go to the **Installed Operators** page. The navigation path depends on your OpenShift version:

    -   On OpenShift 4.20 and later, click **Ecosystem** → **Installed Operators**.
    -   On OpenShift 4.19, click **Operators** → **Installed Operators**.
3.  Search for the **Red Hat OpenShift AI** Operator, and then click the Operator name to open the Operator details page.

4.  Click the **Data Science Cluster** tab.

5.  Click the default instance name \(for example, **default-dsc**\) to open the instance details page.

6.  Click the **YAML** tab to show the instance specifications.

7.  In the `spec:components` section, set the `managementState` field for the `trustyai` component to `Managed`:

    ```
     trustyai:
        managementState: Managed
    ```

8.  Click **Save**.


## Verification

Check the status of the **trustyai-service-operator** pod:

1.  In the OpenShift console, from the **Project** list, select **redhat-ods-applications**.
2.  Click **Workloads** → **Deployments**.
3.  Search for the **trustyai-service-operator-controller-manager** deployment. Check the status:
    1.  Click the deployment name to open the deployment details page.
    2.  Click the **Pods** tab.
    3.  View the pod status.

        When the status of the **trustyai-service-operator-controller-manager-_&lt;pod-id&gt;_** pod is **Running**, the pod is ready to use.
