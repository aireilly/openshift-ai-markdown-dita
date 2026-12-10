---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Update component installation status after upgrade {#updating-installation-status-of-openshift-ai-components-using-web-console}

After upgrading OpenShift AI, use the OpenShift web console to inspect and update the installation status of components of Red Hat OpenShift AI on your cluster.

## Prerequisites

-   You have upgraded OpenShift AI to <ph conref="../shared/variables.dita#variables/product-version"/>.
-   You have cluster administrator privileges for your OpenShift cluster.

## About this task

!!! important
    The upgrade process uses the values of the previous version’s `DataScienceCluster` object. New components are not automatically added to the object.

## Procedure

1.  Log in to the OpenShift web console as a cluster administrator.

2.  Go to the **Installed Operators** page. The navigation path depends on your OpenShift version:

    -   On OpenShift 4.20 and later, click **Ecosystem** → **Installed Operators**.
    -   On OpenShift 4.19, click **Operators** → **Installed Operators**.
3.  Click the **Red Hat OpenShift AI** Operator.

4.  Click the **Data Science Cluster** tab.

5.  On the **DataScienceClusters** page, click the `default-dsc` object.

6.  Click the **YAML** tab.

    An embedded YAML editor opens showing the default custom resource \(CR\) for the `DataScienceCluster` object, similar to the following example:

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

7.  In the `spec.components` section of the CR, for each OpenShift AI component shown, set the value of the `managementState` field to either `Managed` or `Removed`. These values are defined as follows:

    Managed
    :   The Operator actively manages the component, installs it, and tries to keep it active. The Operator will upgrade the component only if it is safe to do so.

    Removed
    :   The Operator actively manages the component but does not install it. If the component is already installed, the Operator will try to remove it.

    !!! important
        -   To learn how to install the distributed workloads feature, see *Installing the distributed workloads components* in the Additional resources section.
        -   To learn how to run distributed workloads in a disconnected environment, see *Running distributed data science workloads in a disconnected environment* in the Additional resources section.

8.  Click **Save**.

    For any components that you updated, OpenShift AI initiates a rollout that affects all pods to use the updated image.


## Verification

1.  Confirm that there is at least one running pod for each component:
    1.  In the OpenShift web console, click **Workloads** → **Pods**.
    2.  In the **Project** list at the top of the page, select `redhat-ods-applications` or your custom applications namespace.
    3.  In the applications namespace, confirm that there are one or more running pods for each of the OpenShift AI components that you installed.
2.  Confirm the status of all installed components:
3.  In the OpenShift web console, go to the **Installed Operators** page. The navigation path depends on your OpenShift version:

    -   On OpenShift 4.20 and later, click **Ecosystem** → **Installed Operators**.
    -   On OpenShift 4.19, click **Operators** → **Installed Operators**.
    1.  Click the **Red Hat OpenShift AI** Operator.
    2.  Click the **Data Science Cluster** tab and select the `DataScienceCluster` object called `default-dsc`.
    3.  Select the **YAML** tab.
    4.  In the `status.components` section, confirm that the components you installed have a `managementState` value of `Managed`.

        !!! note
            If a component shows with the `component-name: {}` format in the `spec.components` section of the CR, the component is not installed.

4.  In the OpenShift AI dashboard, users can view the list of the installed OpenShift AI components, their corresponding source \(upstream\) components, and the versions of the installed components, as described in *Viewing installed OpenShift AI components* in the Additional resources section.

## Additional resources

-   [Installing the distributed workloads components](installing-the-distributed-workloads-components.md)
-   [Installing the distributed workloads components in a disconnected environment](installing-the-distributed-workloads-components.md)
-   [Running distributed data science workloads in a disconnected environment](../develop/running-distributed-data-science-workloads-disconnected-env.md)
-   [Viewing installed OpenShift AI components](viewing-installed-components.md)
-   [Viewing installed OpenShift AI components in a disconnected environment](viewing-installed-components.md)
