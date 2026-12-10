---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Enable the Feature Store component {#enabling-the-feature-store-component}

To allow the ML engineers and data scientists in your organization to work with machine learning features, you must enable the Feature Store component in Red Hat OpenShift AI.

## Prerequisites

-   You have cluster administrator privileges for your OpenShift cluster.
-   You have installed OpenShift AI.

## Procedure

1.  Log in to the OpenShift web console as a cluster administrator.

2.  Go to the **Installed Operators** page. The navigation path depends on your OpenShift version:

    -   On OpenShift 4.20 and later, click **Ecosystem** → **Installed Operators**.
    -   On OpenShift 4.19, click **Operators** → **Installed Operators**.
3.  Click the **Red Hat OpenShift AI** Operator.

4.  Click the **Data Science Cluster** tab.

5.  Click the default instance name \(for example, **default-dsc**\) to open the instance details page.

6.  Click the **YAML** tab.

7.  Edit the `spec:components` section. For the `feastoperator` component, set the `managementState` field to `Managed`:

    ```yaml
    spec:
      components:
        feastoperator:
          managementState: Managed
    ```

8.  Click **Save**.


## Verification

Check the status of the `feast-operator-controller-manager-<pod-id>` pod:

1.  Click **Workloads** → **Deployments**.
2.  From the **Project** list, select **redhat-ods-applications**.
3.  Search for the **feast-operator-controller-manager** deployment.
4.  Click the **feast-operator-controller-manager** deployment name to open the deployment details page.
5.  Click the **Pods** tab.
6.  View the pod status.

When the status of the `feast-operator-controller-manager-<pod-id>` pod is **Running**, Feature Store is enabled.

## Next steps

-   Create a Feature Store instance in a project.
