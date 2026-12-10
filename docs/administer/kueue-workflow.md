---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Kueue workflow {#kueue-workflow}

Managing workloads with Kueue in OpenShift AI involves tasks for OpenShift cluster administrators, OpenShift AI administrators, and machine learning \(ML\) engineers or data scientists:

**Cluster administrator**

Installs and configures Kueue:

1.  Installs the Red Hat build of Kueue Operator on the cluster, as described in the *Red Hat build of Kueue documentation* in Additional resources.
2.  Activates the Kueue integration by setting the `managementState` to `Unmanaged` in the `DataScienceCluster` custom resource, as described in *Configure workload management with Kueue* in Additional resources.
3.  Chooses a queue management mode:
    -   **Operator-managed queues:** Sets `autoCreateQueues` to `true` to have the Operator create default `ClusterQueue` and `LocalQueue` resources.
    -   **Self-managed queues:** Keeps `autoCreateQueues` set to `false` or omits it, then creates `ClusterQueue` and `LocalQueue` resources outside the Operator by using GitOps, `kubectl`, or the Red Hat build of Kueue Operator directly. For more information, see *Manage ClusterQueues and LocalQueues outside the Operator* in Additional resources.
4.  Configures quotas to optimize resource allocation for user workloads, as described in the *Red Hat build of Kueue documentation* in Additional resources.
5.  Enables Kueue in the dashboard by setting `disableKueue` to `false` in the `OdhDashboardConfig` custom resource, as described in *Enable Kueue in the dashboard* in Additional resources.

    !!! note
        When Kueue is enabled in the dashboard, OpenShift AI automatically enables Kueue management for all new projects created from the dashboard.


**OpenShift AI administrator**

Prepares the OpenShift AI environment:

1.  Creates Kueue-enabled hardware profiles so that users can submit workloads from the OpenShift AI dashboard, as described in *Working with hardware profiles* in Additional resources.

**ML Engineer or data scientist**

Submits workloads to the queuing system and monitors scheduling status:

1.  For workloads created from the OpenShift AI dashboard, such as workbenches and model servers, selects a Kueue-enabled hardware profile during creation.
2.  For workloads created by using a command-line interface or a software development kit \(SDK\), such as distributed training jobs, adds the `kueue.x-k8s.io/queue-name` label to the workload’s YAML manifest and sets its value to the target `LocalQueue` name.
3.  After starting or creating a workbench, views the scheduling status on the **Workbenches** tab. For Kueue-managed workbenches, the status shows the current Kueue state, such as **Queued** or **Starting**, and the queue position when available.

!!! note
    When Kueue is enabled in the dashboard, workbenches that were created through GitOps or the command-line interface without the `kueue.x-k8s.io/queue-name` label bypass Kueue scheduling and show an anomaly warning on the **Workbenches** tab.

## Additional resources

-   [Red Hat build of Kueue documentation](https://docs.redhat.com/en/documentation/openshift_container_platform/latest/html/ai_workloads/red-hat-build-of-kueue)
-   [Configure workload management with Kueue](configuring-workload-management-with-kueue.md)
-   [Manage ClusterQueues and LocalQueues outside the Operator](managing-queues-outside-the-operator.dita)
-   [Enable Kueue in the dashboard](enabling-kueue-in-the-dashboard.md)
-   [View workbench scheduling status](../develop/viewing-workbench-scheduling-status.md)
-   [Working with hardware profiles](https://docs.redhat.com/en/documentation/red_hat_openshift_ai_self-managed/3.5/html/working_with_accelerators/working-with-hardware-profiles_accelerators)
