---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Configure workload management with Kueue {#configuring-workload-management-with-kueue}

To use workload queuing in OpenShift AI, install the Red Hat build of Kueue Operator, activate the Kueue integration, and choose how to manage queue resources. The Operator can create default queue resources automatically, or you can manage queues outside the Operator for strict quota control.

## Prerequisites

-   You have cluster administrator privileges for your OpenShift cluster.
-   You are using OpenShift 4.19 or later.
-   You have installed and configured the **cert-manager Operator for Red Hat OpenShift** for your cluster.
-   You have installed the OpenShift CLI \(`oc`\) as described in the appropriate documentation for your cluster:
    -   [Installing the OpenShift CLI](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/cli_tools/openshift-cli-oc#installing-openshift-cli) for OpenShift Container Platform
    -   [Installing the OpenShift CLI](https://docs.redhat.com/en/documentation/red_hat_openshift_service_on_aws/4/html/cli_tools/openshift-cli-oc#installing-openshift-cli) for Red Hat OpenShift Service on AWS

## Procedure

1.  In a terminal window, log in to the OpenShift CLI \(`oc`\) as shown in the following example:

    ```terminal
    $ oc login <openshift_cluster_url> -u <admin_username> -p <password>
    ```

2.  Install the Red Hat build of Kueue Operator on your OpenShift cluster as described in the [Red Hat build of Kueue documentation](https://docs.redhat.com/en/documentation/openshift_container_platform/latest/html/ai_workloads/red-hat-build-of-kueue).

3.  Activate the Kueue integration. Choose one of the following options based on how you want to manage queue resources.

    !!! note
        In OpenShift AI <ph conref="../shared/variables.dita#variables/product-version"/>, the `autoCreateQueues` field defaults to `false`. The Operator does not create default `ClusterQueue` or `LocalQueue` resources unless you explicitly set `autoCreateQueues` to `true`.

    -   **Operator-managed queues with predefined names:** To have the Operator create default queue resources with the predefined name `default`, run the following command. Replace `<operator_namespace>` with your Operator namespace. The default Operator namespace is `redhat-ods-operator`.

        ```terminal
        $ oc patch datasciencecluster default-dsc --type='merge' -p '{"spec":{"components":{"kueue":{"managementState":"Unmanaged","autoCreateQueues":true}}}}' -n <operator_namespace>
        ```

    -   **Operator-managed queues with custom names:** To have the Operator create default queue resources with custom names, run the following command. Replace `<example_cluster_queue>` and `<example_local_queue>` with your custom queue names, and replace `<operator_namespace>` with your Operator namespace. The default Operator namespace is `redhat-ods-operator`.

        ```terminal
        $ oc patch datasciencecluster default-dsc --type='merge' -p '{"spec":{"components":{"kueue":{"managementState":"Unmanaged","autoCreateQueues":true,"defaultClusterQueueName":"<example_cluster_queue>","defaultLocalQueueName":"<example_local_queue>"}}}}' -n <operator_namespace>
        ```

    -   **Self-managed queues:** To manage queue resources outside the Operator by using GitOps, `kubectl`, or the Red Hat build of Kueue Operator directly, run the following command. Replace `<operator_namespace>` with your Operator namespace. The default Operator namespace is `redhat-ods-operator`.

        ```terminal
        $ oc patch datasciencecluster default-dsc --type='merge' -p '{"spec":{"components":{"kueue":{"managementState":"Unmanaged"}}}}' -n <operator_namespace>
        ```

        Because `autoCreateQueues` defaults to `false`, this command activates the Kueue integration without creating Operator-managed queue resources. You must create `ClusterQueue` and `LocalQueue` resources before submitting workloads. For more information, see [Manage ClusterQueues and LocalQueues outside the Operator](managing-queues-outside-the-operator.dita).


## Verification

1.  Verify that the `Kueue` custom resource was created:

    ```terminal
    $ oc get kueue -A
    ```

    You see a `Kueue` CR listed. If no resource is returned, the OpenShift AI Operator has not activated Kueue, and subsequent steps fail.

2.  Verify that the Red Hat build of Kueue pods are running:

    ```terminal
    $ oc get pods -n openshift-kueue-operator
    ```

    If the Red Hat build of Kueue Operator was installed in a custom namespace, replace `openshift-kueue-operator` with your namespace.

    You see output similar to the following example:

    ```
    kueue-controller-manager-d9fc745df-ph77w    1/1     Running
    openshift-kueue-operator-69cfbf45cf-lwtpm   1/1     Running
    ```

3.  If you chose Operator-managed queues, verify that the default `ClusterQueue` was created:

    ```terminal
    $ oc get clusterqueues
    ```

4.  If you chose self-managed queues, verify that no Operator-managed `ClusterQueue` exists:

    ```terminal
    $ oc get clusterqueues -l platform.opendatahub.io/part-of=kueue
    ```

    The output should show no resources.


## Next steps

-   [Manage ClusterQueues and LocalQueues outside the Operator](managing-queues-outside-the-operator.dita)
-   [Red Hat build of Kueue documentation](https://docs.redhat.com/en/documentation/openshift_container_platform/latest/html/ai_workloads/red-hat-build-of-kueue)
-   [Enable Kueue in the dashboard](enabling-kueue-in-the-dashboard.md)
-   [Working with hardware profiles](https://docs.redhat.com/en/documentation/red_hat_openshift_ai_self-managed/3.5/html/working_with_accelerators/working-with-hardware-profiles_accelerators)
