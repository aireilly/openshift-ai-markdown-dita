---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Install Red Hat OpenShift AI components by using the CLI {#installing-openshift-ai-components-using-cli}

To install Red Hat OpenShift AI components by using the OpenShift CLI \(`oc`\), you must create and configure a `DataScienceCluster` object.

## Prerequisites

-   The Red Hat OpenShift AI Operator is installed on your OpenShift cluster. See the installation instructions for *connected environments* or *disconnected environments*.
-   You have cluster administrator privileges for your OpenShift cluster.
-   You have installed the OpenShift CLI \(`oc`\) as described in the appropriate documentation for your cluster:
    -   *Installing the OpenShift CLI* for OpenShift Container Platform
    -   *Installing the OpenShift CLI* for Red Hat OpenShift Service on AWS
-   If you are using custom namespaces, you have created the namespaces.

## About this task

!!! important
    The following procedure describes how to create and configure a `DataScienceCluster` object to install Red Hat OpenShift AI components as part of a *new* installation.

    For information about changing the installation status of OpenShift AI components *after* installation, see the instructions for *connected environments* or *disconnected environments*.

## Procedure

1.  Open a new terminal window.

2.  Follow these steps to log in to your OpenShift cluster as a cluster administrator:

    1.  In the upper-right corner of the OpenShift web console, click your user name and select **Copy login command**.

    2.  After you have logged in, click **Display token**.

    3.  Copy the **Log in with this token** command and paste it in your terminal.

        ```
        $ oc login --token=<token> --server=<openshift_cluster_url>
        ```

3.  Create a `DataScienceCluster` object custom resource \(CR\) file, for example, `rhods-operator-dsc.yaml`.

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
        ogx:
          managementState: Removed
        mlflowoperator:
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
4.  In the `spec.components` section of the CR, for each OpenShift AI component shown, set the value of the `managementState` field to either `Managed` or `Removed`. These values are defined as follows:

    Managed
    :   The Operator actively manages the component, installs it, and tries to keep it active. The Operator will upgrade the component only if it is safe to do so.

    Removed
    :   The Operator actively manages the component but does not install it. If the component is already installed, the Operator will try to remove it.

    !!! important
        -   To learn how to install the distributed workloads components, see *Installing the distributed workloads components*.
        -   For disconnected environments, see *Installing the distributed workloads components in a disconnected environment*.
        -   To learn how to run distributed workloads in a disconnected environment, see *Running distributed data science workloads in a disconnected environment*.

5.  Create the `DataScienceCluster` object in your OpenShift cluster to install the specified OpenShift AI components.

    ```
    $ oc create -f rhods-operator-dsc.yaml
    ```

    You see output similar to the following:

    ```
    datasciencecluster.datasciencecluster.opendatahub.io/default-dsc created
    ```


## Verification

1.  Confirm that there is at least one running pod for each component:
    1.  In the OpenShift web console, click **Workloads** → **Pods**.
    2.  In the **Project** list at the top of the page, select `redhat-ods-applications`.
    3.  In the applications namespace, confirm that there are one or more running pods for each of the OpenShift AI components that you installed.
2.  Confirm the status of all installed components:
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

3.  In the OpenShift AI dashboard, users can view the list of the installed OpenShift AI components, their corresponding source \(upstream\) components, and the versions of the installed components.

    See the instructions for *connected environments* or *disconnected environments*.

    Next steps:

    -   If you are using OpenStack, CodeReady Containers \(CRC\), or other private cloud environments without integrated external DNS, manually configure DNS A or CNAME records after the LoadBalancer IP becomes available. For more information, see *Configuring External DNS for RHOAI 3.x on OpenStack and Private Clouds*.
    -   To configure custom CPU and memory resource allocations for the OAuth proxy sidecar container in KServe inference service pods, see *Configure OAuth proxy sidecar resources for KServe*.
    -   For disconnected environments, see *Configure OAuth proxy sidecar resources for KServe in a disconnected environment*.
    -   Complete any additional configuration required for the components you enabled. See the component-specific configuration sections for details.

## Additional resources

-   [Changing component installation status in connected environments](updating-installation-status-of-openshift-ai-components-using-web-console.md)
-   [Changing component installation status in disconnected environments](updating-installation-status-of-openshift-ai-components-using-web-console.md)
-   [Installing the Red Hat OpenShift AI Operator in connected environments](installing-the-openshift-ai-operator.md)
-   [Installing the Red Hat OpenShift AI Operator in disconnected environments](installing-the-openshift-ai-operator.md)
-   [Installing the OpenShift CLI for OpenShift Container Platform](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/cli_tools/openshift-cli-oc#installing-openshift-cli)
-   [Installing the OpenShift CLI for Red Hat OpenShift Service on AWS](https://docs.redhat.com/en/documentation/red_hat_openshift_service_on_aws/4/html/cli_tools/openshift-cli-oc#installing-openshift-cli)
-   [Installing the distributed workloads components](installing-the-distributed-workloads-components.md)
-   [Installing the distributed workloads components in a disconnected environment](installing-the-distributed-workloads-components.md)
-   [Running distributed data science workloads in a disconnected environment](../develop/running-distributed-data-science-workloads-disconnected-env.md)
-   [Viewing installed components in connected environments](viewing-installed-components.md)
-   [Viewing installed components in disconnected environments](viewing-installed-components.md)
-   [Configuring External DNS for RHOAI 3.x on OpenStack and Private Clouds](https://access.redhat.com/articles/7133770)
-   [Configure OAuth proxy sidecar resources for KServe](configuring-oauth-proxy-sidecar-resources.md)
-   [Configure OAuth proxy sidecar resources for KServe in a disconnected environment](configuring-oauth-proxy-sidecar-resources.md)
