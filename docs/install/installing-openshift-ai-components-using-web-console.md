---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Install Red Hat OpenShift AI components by using the web console {#installing-openshift-ai-components-using-web-console}

To install Red Hat OpenShift AI components by using the OpenShift web console, you must create and configure a `DataScienceCluster` object.

## Prerequisites

-   The Red Hat OpenShift AI Operator is installed on your OpenShift cluster. See the installation instructions for [connected environments](installing-the-openshift-ai-operator.md) or [disconnected environments](installing-the-openshift-ai-operator.md).
-   You have cluster administrator privileges for your OpenShift cluster.
-   If you are using custom namespaces, you have created the namespaces.

## About this task

!!! important
    The following procedure describes how to create and configure a `DataScienceCluster` object to install Red Hat OpenShift AI components as part of a *new* installation.

    -   For information about changing the installation status of OpenShift AI components *after* installation, see the instructions for [connected environments](updating-installation-status-of-openshift-ai-components-using-web-console.md) or [disconnected environments](updating-installation-status-of-openshift-ai-components-using-web-console.md).

## Procedure

1.  Log in to the OpenShift web console as a cluster administrator.

2.  Go to the **Installed Operators** page. The navigation path depends on your OpenShift version:

    -   On OpenShift 4.20 and later, click **Ecosystem** → **Installed Operators**.
    -   On OpenShift 4.19, click **Operators** → **Installed Operators**.
3.  Click the **Red Hat OpenShift AI** Operator.

4.  Click the **Data Science Cluster** tab.

5.  Click **Create DataScienceCluster**.

6.  For **Configure via**, select **YAML view**.

    An embedded YAML editor opens showing a default custom resource \(CR\) for the `DataScienceCluster` object, similar to the following example:

    ```yaml
    apiVersion: datasciencecluster.opendatahub.io/v2
    kind: DataScienceCluster
    metadata:
      name: default-dsc
    spec:
      components:
        aipipelines:
          argoWorkflowsControllers:
            managementState: Removed
          managementState: Removed
        dashboard:
          managementState: Removed
        feastoperator:
          managementState: Removed
        kserve:
          managementState: Removed
        kueue:
          managementState: Removed
          # Queue fields below take effect only when managementState is Unmanaged
          # autoCreateQueues: false
          # defaultClusterQueueName: default
          # defaultLocalQueueName: default
        mcplifecycleoperator:
          managementState: Removed
        mlflowoperator:
          managementState: Removed
        ogx:
          managementState: Removed
        modelregistry:
          managementState: Removed
          registriesNamespace: rhoai-model-registries
        ray:
          managementState: Removed
        trainer:
          managementState: Removed
        trainingoperator:
          managementState: Removed
        trustyai:
          managementState: Removed
        workbenches:
          managementState: Removed
          workbenchNamespace: rhods-notebooks
    ```

    -   `kueue` queue configuration fields: `autoCreateQueues`, `defaultClusterQueueName`, `defaultLocalQueueName`. These fields take effect only when `managementState` is set to `Unmanaged`. The `autoCreateQueues` field controls whether the Operator automatically creates default `ClusterQueue` and `LocalQueue` resources. Defaults to `false`. Set to `true` to enable Operator-managed queue creation.
    -   `argoWorkflowsControllers.managementState`: To use your own Argo Workflows instance with the `aipipelines` component, set this to `Removed`. This allows you to integrate with a managed Argo Workflows installation already on your OpenShift cluster and avoid conflicts with the embedded controller. See *Configuring pipelines with your own Argo Workflows instance*.
    -   `workbenchNamespace`: To use the predefined workbench namespace, set this value to `rhods-notebooks` or omit this line. To use a custom workbench namespace, set this value to your namespace.
7.  In the `spec.components` section of the CR, for each OpenShift AI component shown, set the value of the `managementState` field to either `Managed` or `Removed`. These values are defined as follows:

    Managed
    :   The Operator actively manages the component, installs it, and tries to keep it active. The Operator will upgrade the component only if it is safe to do so.

    Removed
    :   The Operator actively manages the component but does not install it. If the component is already installed, the Operator will try to remove it.

    !!! important
        -   To learn how to install the distributed workloads components, see [Installing the distributed workloads components](installing-the-distributed-workloads-components.md).
        -   For disconnected environments, see [Installing the distributed workloads components in a disconnected environment](installing-the-distributed-workloads-components.md).
        -   To learn how to run distributed workloads in a disconnected environment, see [Running distributed data science workloads in a disconnected environment](../develop/running-distributed-data-science-workloads-disconnected-env.md).

8.  Click **Create**.


## Verification

1.  Confirm the status of all installed components:
    1.  Go to the **Installed Operators** page. The navigation path depends on your OpenShift version:

        -   On OpenShift 4.20 and later, click **Ecosystem** → **Installed Operators**.
        -   On OpenShift 4.19, click **Operators** → **Installed Operators**.
    2.  Click the **Red Hat OpenShift AI** Operator.
    3.  Click the **Data Science Cluster** tab.
    4.  For the `DataScienceCluster` object called `default-dsc`, verify that the status is `Phase: Ready`.

        !!! note
            When you edit the `spec.components` section to change the installation status of a component, the `default-dsc` status also changes. During the initial installation, it might take a few minutes for the status phase to change from `Progressing` to `Ready`. You can access the OpenShift AI dashboard before the `default-dsc` status phase is `Ready`, but all components might not be ready.

    5.  Click the `default-dsc` link to display the data science cluster details.
    6.  Select the **YAML** tab.
    7.  In the `status.installedComponents` section, confirm that the components you installed have a status value of `true`.

        !!! note
            If a component shows with the `component-name: {}` format in the `spec.components` section of the CR, the component is not installed.

2.  Confirm that there is at least one running pod for each component:
    1.  In the OpenShift web console, click **Workloads** → **Pods**.
    2.  In the **Project** list at the top of the page, select `redhat-ods-applications` or your custom applications namespace.
    3.  In the applications namespace, confirm that there are one or more running pods for each of the OpenShift AI components that you installed.
3.  In the OpenShift AI dashboard, users can view the list of the installed OpenShift AI components, their corresponding source \(upstream\) components, and the versions of the installed components. See the instructions for [connected environments](viewing-installed-components.md) or [disconnected environments](viewing-installed-components.md).

## Next steps

-   If you are using OpenStack, CodeReady Containers \(CRC\), or other private cloud environments without integrated external DNS, manually configure DNS A or CNAME records after the LoadBalancer IP becomes available. For more information, see [Configuring External DNS for RHOAI 3.x on OpenStack and Private Clouds](https://access.redhat.com/articles/7133770).
-   Complete any additional configuration required for the components you enabled. See the component-specific configuration sections for details.
