---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Migrate to the Red Hat build of Kueue Operator {#migrating-to-the-rhbok-operator}

Starting with OpenShift AI 2.24, the embedded Kueue component for managing distributed workloads is deprecated.

## Prerequisites

-   Your environment is currently using the embedded Kueue component. That is, the `spec.components.kueue.managementState` field in the `DataScienceCluster` custom resource is set to `Managed`.

    !!! note
        If `spec.components.kueue.managementState` is set to `Removed` or `Unmanaged`, skip this migration.

-   You have cluster administrator privileges for your OpenShift cluster.
-   You are using OpenShift 4.19 or later.
-   You have installed and configured the **cert-manager Operator for Red Hat OpenShift** for your cluster.

## About this task

OpenShift AI now uses the Red Hat build of Kueue Operator to provide enhanced workload scheduling for distributed training, workbench, and model serving workloads.

Check if your environment is using the embedded Kueue component by verifying the `spec.components.kueue.managementState` field in the `DataScienceCluster` custom resource. If the field is set to `Managed`, you must migrate to the Red Hat build of Kueue Operator before upgrading OpenShift AI to avoid controller conflicts and ensure continued support for queue-based workloads.

OpenShift AI does not automatically migrate workloads, and you cannot install both the embedded Kueue and the Red Hat build of Kueue Operator on the same cluster.

## Procedure

1.  Optional: When you migrate from the embedded Kueue to Red Hat build of Kueue, the OpenShift AI Operator automatically moves your existing Kueue configuration from the `kueue-manager-config` ConfigMap to the `Kueue` custom resource \(CR\).

    If you want to keep the `kueue-manager-config` ConfigMap for reference, run the following command. Replace `<applications_namespace>` with your OpenShift AI applications namespace. The default namespace is `redhat-ods-applications`.

    ```terminal
    $ oc annotate configmap kueue-manager-config -n <applications_namespace> opendatahub.io/managed=false
    ```

2.  Log in to the OpenShift web console as a cluster administrator.

3.  Uninstall the embedded Kueue component to avoid potential configuration conflicts.

    !!! note
        If you need to keep workloads running without interruption, you can skip this step. However, skipping it is not recommended because it might cause temporary configuration issues during the OpenShift AI upgrade.

    1.  Go to the **Installed Operators** page. The navigation path depends on your OpenShift version:

        <div>

        -   On OpenShift 4.20 and later, click **Ecosystem** → **Installed Operators**.
        -   On OpenShift 4.19, click **Operators** → **Installed Operators**.

        </div>
    2.  Click the Red Hat OpenShift AI Operator.

    3.  Click the **Data Science Cluster** tab.

    4.  Click the **default-dsc** object.

    5.  Click the **YAML** tab.

    6.  Set `spec.components.kueue.managementState` to `Removed` as shown:

        ```yaml
        spec:
          components:
            kueue:
              managementState: Removed
        ```

    7.  Click **Save**.

    8.  Wait for the OpenShift AI Operator to reconcile, and then verify that the embedded Kueue was removed:

        <div>

        -   On the **Details** tab of the `default-dsc` object, check that the **KueueReady** condition has a **Status** of `False` and a **Reason** of `Removed`.
        -   Go to **Workloads** → **Deployments**, select the project where OpenShift AI is installed \(for example, `redhat-ods-applications`\), and confirm that Kueue-related deployments \(for example, `kueue-controller-manager`\) are no longer present.

        </div>
4.  Install the Red Hat build of Kueue Operator on your OpenShift cluster:

    1.  Follow the steps to install the Red Hat build of Kueue Operator, as described in the [Red Hat build of Kueue documentation](https://docs.redhat.com/en/documentation/openshift_container_platform/latest/html/ai_workloads/red-hat-build-of-kueue).

    2.  Go to **Ecosystem** → **Installed Operators** and confirm that the Red Hat build of Kueue Operator is listed with **Status** as **Succeeded**.

5.  Activate the Red Hat build of Kueue Operator in OpenShift AI:

    1.  In the web console, go to the **Installed Operators** page. The navigation path depends on your OpenShift version:

        <div>

        -   On OpenShift 4.20 and later, click **Ecosystem** → **Installed Operators**.
        -   On OpenShift 4.19, click **Operators** → **Installed Operators**.

        </div>
    2.  Click the Red Hat OpenShift AI Operator.

    3.  Click the **Data Science Cluster** tab.

    4.  Click the **default-dsc** object.

    5.  Click the **YAML** tab.

    6.  Set `spec.components.kueue.managementState` to `Unmanaged` and choose a queue management mode. The following examples show the available options.

        !!! note
            In OpenShift AI <ph conref="../shared/variables.dita#variables/product-version"/>, `autoCreateQueues` defaults to `false`. If you want the Operator to create default queue resources after migrating from embedded Kueue, you must explicitly set `autoCreateQueues` to `true`.

        <div>

        -   To use Operator-managed queues with the predefined queue names, apply the following configuration:

            ```yaml
            spec:
              components:
                kueue:
                  managementState: Unmanaged
                  autoCreateQueues: true
            ```

        -   To use Operator-managed queues with custom queue names, apply the following configuration, replacing `<example_cluster_queue>` and `<example_local_queue>` with your custom values:

            ```yaml
            spec:
              components:
                kueue:
                  managementState: Unmanaged
                  autoCreateQueues: true
                  defaultClusterQueueName: <example_cluster_queue>
                  defaultLocalQueueName: <example_local_queue>
            ```

        -   To manage queue resources outside the Operator, set only `managementState` to `Unmanaged` and omit `autoCreateQueues`. For more information, see [Manage ClusterQueues and LocalQueues outside the Operator](managing-queues-outside-the-operator.dita).

        </div>
    7.  Click **Save**.

6.  Enable Kueue management for existing projects by applying the `kueue.openshift.io/managed=true` label to each project namespace:

    ```terminal
    $ oc label namespace <project_namespace> kueue.openshift.io/managed=true --overwrite
    ```

    Replace `<project_namespace>` with the name of your project.

    !!! note
        Kueue validation and queue enforcement apply only to workloads in namespaces labeled with `kueue.openshift.io/managed=true`.


## Verification

1.  Verify that the embedded Kueue component was removed by confirming that Kueue-related deployments are no longer present in the OpenShift AI applications namespace:

    ```terminal
    $ oc get deployments -n <applications_namespace> | grep kueue
    ```

    The output should be empty, indicating that no Kueue-related deployments exist.

2.  Verify that the `DataScienceCluster` resource shows a healthy `Unmanaged` status for Kueue:

    ```terminal
    $ oc get datasciencecluster default-dsc -o jsonpath='{.status.conditions[?(@.type=="KueueReady")]}{"\n"}'
    ```

    Confirm that the `reason` field shows `Unmanaged`.

3.  Verify that the Red Hat build of Kueue Operator pods are running:

    ```terminal
    $ oc get pods -n openshift-kueue-operator
    ```

    If the Red Hat build of Kueue Operator was installed in a custom namespace, replace `openshift-kueue-operator` with your namespace.

4.  Verify that queue resources are available:

    ```terminal
    $ oc get clusterqueues
    $ oc get localqueues --all-namespaces
    ```

5.  Verify that existing workloads in the queue continue to be processed by the Red Hat build of Kueue controllers by submitting a test workload and confirming that it is admitted.

## Next steps

-   [Red Hat build of Kueue documentation](https://docs.redhat.com/en/documentation/openshift_container_platform/latest/html/ai_workloads/red-hat-build-of-kueue)
-   [Enable Kueue in the dashboard](enabling-kueue-in-the-dashboard.md)
-   [Working with hardware profiles](https://docs.redhat.com/en/documentation/red_hat_openshift_ai_self-managed/3.5/html/working_with_accelerators/working-with-hardware-profiles_accelerators)
