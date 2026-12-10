---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Enable Kueue in the dashboard {#enabling-kueue-in-the-dashboard}

Enable Kueue in the OpenShift AI dashboard so that users can select Kueue-enabled options when creating workloads.

## Prerequisites

-   You have cluster administrator privileges for your OpenShift cluster.
-   You are using OpenShift 4.19 or later.
-   You have installed and activated the Red Hat build of Kueue Operator, as described in [Configure workload management with Kueue](configuring-workload-management-with-kueue.md).
-   You have configured quotas, as described in the [Red Hat build of Kueue documentation](https://docs.redhat.com/en/documentation/openshift_container_platform/latest/html/ai_workloads/red-hat-build-of-kueue).

## About this task

When you enable Kueue in the dashboard, OpenShift AI automatically enables Kueue management for all new projects created from the dashboard. For these projects, OpenShift AI applies the `kueue.openshift.io/managed=true` label to the namespace and creates a `LocalQueue` object if one does not already exist. The `LocalQueue` object is created with the `opendatahub.io/managed=false` annotation, so it is not managed after creation. Cluster administrators can modify or delete it as needed. A validating webhook then enforces that any new or updated workload resource in a Kueue-enabled project includes the `kueue.x-k8s.io/queue-name` label.

!!! note
    This dashboard-triggered `LocalQueue` creation in new project namespaces is independent of the `autoCreateQueues` setting in the `DataScienceCluster` resource. The `autoCreateQueues` field controls whether the Operator creates default `ClusterQueue` and `LocalQueue` resources at the `DataScienceCluster` level. The dashboard creates a `LocalQueue` in new projects regardless of whether `autoCreateQueues` is `true` or `false`.

!!! note
    For existing projects, or for projects created by using the OpenShift CLI \(`oc`\), you must enable Kueue management manually by applying the `kueue.openshift.io/managed=true` label to the project namespace.

    ```terminal
    $ oc label namespace <project_namespace> kueue.openshift.io/managed=true --overwrite
    ```

## Procedure

1.  In a terminal window, log in to the OpenShift CLI \(`oc`\) as shown in the following example:

    ```terminal
    $ oc login <openshift_cluster_url> -u <admin_username> -p <password>
    ```

2.  Update the `odh-dashboard-config` custom resource in the OpenShift AI applications namespace. Replace `<applications_namespace>` with your OpenShift AI applications namespace. The default is `redhat-ods-applications`.

    ```terminal
    $ oc patch odhdashboardconfig odh-dashboard-config \
      -n <applications_namespace> \
      --type merge \
      -p '{"spec":{"dashboardConfig":{"disableKueue":false}}}'
    ```


## Verification

1.  From the OpenShift AI dashboard, create a new project.
2.  Verify that the project namespace is labeled for Kueue management:

    ```terminal
    $ oc get ns <project_namespace> -o jsonpath='{.metadata.labels.kueue\.openshift\.io/managed}{"\n"}'
    ```

    The output should be `true`.

3.  Confirm that a `LocalQueue` exists for the project namespace:

    ```terminal
    $ oc get localqueues -n <project_namespace>
    ```

    The `LocalQueue` might be created by the dashboard for new projects, by the Operator when `autoCreateQueues` is `true`, or by the cluster administrator when managing queues outside the Operator.

4.  Create a test workload, for example a `Notebook`, and verify that it includes the `kueue.x-k8s.io/queue-name` label.

## Next steps

-   [Working with hardware profiles](https://docs.redhat.com/en/documentation/red_hat_openshift_ai_self-managed/3.5/html/working_with_accelerators/working-with-hardware-profiles_accelerators)
