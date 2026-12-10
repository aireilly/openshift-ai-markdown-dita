---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Kueue workload management {#overview-of-managing-workloads-with-kueue}

You can use Kueue in OpenShift AI to manage AI and machine learning workloads at scale. Kueue controls how cluster resources are allocated and shared through hierarchical quota management, dynamic resource allocation, and prioritized job scheduling. These capabilities help prevent cluster contention, ensure fair access across teams, and optimize the use of heterogeneous compute resources, such as hardware accelerators.

You can use Kueue to schedule diverse workloads, including distributed training jobs \(`RayJob`, `RayCluster`, `PyTorchJob`\), workbenches \(`Notebook`\), and model serving \(`InferenceService`\). Kueue validation and queue enforcement apply only to workloads in namespaces with the `kueue.openshift.io/managed=true` label.

Using Kueue in OpenShift AI provides these benefits:

-   Prevents resource conflicts and prioritizes workload processing
-   Manages quotas across teams and projects
-   Ensures consistent scheduling for all workload types
-   Maximizes GPU and other specialized hardware use

!!! important
    Starting with OpenShift AI 2.24, the embedded Kueue component for managing distributed workloads is deprecated. Kueue is now provided through Red Hat build of Kueue, which is installed and managed by the Red Hat build of Kueue Operator. You cannot install both the embedded Kueue and the Red Hat build of Kueue Operator on the same cluster because this creates conflicting controllers that manage the same resources.

    OpenShift AI does not automatically migrate existing workloads. To ensure your workloads continue using queue management after upgrading, cluster administrators must manually migrate from the embedded Kueue to the Red Hat build of Kueue Operator. For more information, see *Migrate to the Red Hat build of Kueue Operator* in the Additional resources section.

**Kueue management states:**

You configure how OpenShift AI interacts with Kueue by setting the `managementState` in the `DataScienceCluster` object.

`Unmanaged`
:   This state is supported for using Kueue with OpenShift AI. In `Unmanaged` state, OpenShift AI integrates with an existing Kueue installation managed by the Red Hat build of Kueue Operator. You must have the Red Hat build of Kueue Operator installed and running on the cluster.

    When you enable `Unmanaged` mode, the OpenShift AI Operator creates a default `Kueue` custom resource \(CR\) if one does not already exist. This prompts the Red Hat build of Kueue Operator to activate Kueue on the cluster.

`Managed`
:   This state is deprecated. Previously, OpenShift AI deployed and managed an embedded Kueue distribution. `Managed` mode is not compatible with the Red Hat build of Kueue Operator. If both are installed, OpenShift AI stops reconciliation to avoid conflicts. You must migrate any environment by using the `Managed` state to the `Unmanaged` state to ensure continued support.

`Removed`
:   This state disables Kueue in OpenShift AI. If the state was previously `Managed`, OpenShift AI uninstalls the embedded Kueue distribution. If the state was previously `Unmanaged`, OpenShift AI stops checking for the external Kueue integration but does not uninstall the Red Hat build of Kueue Operator. An empty `managementState` value also functions as `Removed`.

**Queue creation modes:**

You control whether the OpenShift AI Operator automatically creates default `ClusterQueue` and `LocalQueue` resources by setting the `autoCreateQueues` field in the `DataScienceCluster` resource.

Operator-managed queues: `autoCreateQueues: true`
:   The Operator creates a default `ClusterQueue` and a `LocalQueue` in each Kueue-managed namespace. The Operator applies the `platform.opendatahub.io/part-of=kueue` label to these resources. You can customize the queue names by using the `defaultClusterQueueName` and `defaultLocalQueueName` fields. This mode is suitable for quick-start deployments and evaluation environments.

Self-managed queues: `autoCreateQueues: false` or omitted
:   The Operator does not create queue resources. You manage all `ClusterQueue` and `LocalQueue` resources outside the Operator by using GitOps tools, `kubectl`, or the Red Hat build of Kueue Operator directly. This mode is the default and is suitable for enterprise multitenant GPU environments that require strict quota control.

    For more information, see *Manage ClusterQueues and LocalQueues outside the Operator* in Additional resources.

!!! note
    When `autoCreateQueues` transitions from `true` to `false`, the Operator stops creating new queue resources but does not remove previously created `ClusterQueue` or `LocalQueue` instances.

**Queue enforcement for projects:**

To ensure workloads do not bypass the queuing system, a validating webhook automatically enforces queuing rules on any project that is enabled for Kueue management. You enable a project for Kueue management by applying the `kueue.openshift.io/managed=true` label to the project namespace.

!!! note
    This validating webhook enforcement method replaces the Validating Admission Policy that was used with the deprecated embedded Kueue component. The system also supports the legacy `kueue-managed` label for backward compatibility, but `kueue.openshift.io/managed=true` is the recommended label going forward.

After a project is enabled for Kueue management, the webhook requires that any new or updated workload has the `kueue.x-k8s.io/queue-name` label. If this label is missing, the webhook prevents the workload from being created or updated.

When `autoCreateQueues` is set to `true`, OpenShift AI creates a default, cluster-scoped `ClusterQueue` and a namespace-scoped `LocalQueue` for that namespace if one does not already exist. These default resources are created with the `opendatahub.io/managed=false` annotation, so they are not managed after creation. Cluster administrators can change or delete them.

When `autoCreateQueues` is set to `false` or is omitted, the Operator does not create queue resources. You must create `ClusterQueue` and `LocalQueue` resources before submitting workloads.

!!! note
    Enabling Kueue in the OpenShift AI dashboard creates a `LocalQueue` in new project namespaces independently of the `autoCreateQueues` setting. This dashboard-triggered queue creation is a separate mechanism from the `DataScienceCluster`-level queue creation controlled by `autoCreateQueues`.

The webhook enforces this rule on the `create` and `update` operations for the following resource types:

-   `InferenceService`
-   `Notebook`
-   `PyTorchJob`
-   `RayCluster`
-   `RayJob`

!!! note
    You can apply hardware profiles to other workload types, but the validation webhook enforces the `kueue.x-k8s.io/queue-name` label requirement only for these specific resource types.

**Restrictions for managing workloads with Kueue:**

When you use Kueue to manage workloads in OpenShift AI, the following restrictions apply:

-   Namespaces must be labeled with `kueue.openshift.io/managed=true` to enable Kueue validation and queue enforcement.
-   All workloads that you create from the OpenShift AI dashboard, such as workbenches and model servers, must use a hardware profile that specifies a local queue.
-   When you specify a local queue in a hardware profile, OpenShift AI automatically applies the corresponding `kueue.x-k8s.io/queue-name` label to workloads that use that profile.
-   You cannot use hardware profiles that contain node selectors or tolerations for node placement. To direct workloads to specific nodes, use a hardware profile that specifies a local queue that is associated with a queue configured with the appropriate resource flavors.
-   Because workbenches are not suspendable workloads, you can only assign them to a local queue that is associated with a non-preemptive cluster queue.
-   When `autoCreateQueues` is set to `true`, the default cluster queue that OpenShift AI creates is non-preemptive. If you manage queues outside the Operator, ensure that your cluster queue is configured as non-preemptive for workbench workloads.

**Workbench scheduling visibility:**

When a project namespace has the `kueue.openshift.io/managed=true` label and Kueue is enabled, the OpenShift AI dashboard provides scheduling visibility for workbenches in that project.

The following indicators are available:

Project-level Kueue indicator
:   An informational banner is displayed on the project details page confirming that the project uses queue-based scheduling. This banner is mutually exclusive with the Kueue-disabled alert.

Workbench scheduling states
:   The **Status** column on the **Workbenches** tab displays Kueue-derived states such as **Queued**, **Inadmissible**, **Preempted**, and **Evicted** for workbenches in the project. When a workbench is admitted by Kueue, the status column shows **Starting** rather than a Kueue-specific label. Data scientists can monitor these states to track the progress of their workbenches through the scheduling system.

Anomaly warning for workbenches bypassing Kueue
:   When a workbench in a Kueue-managed namespace lacks the `kueue.x-k8s.io/queue-name` label, it bypasses Kueue scheduling entirely. The dashboard shows a warning indicator on those workbench rows with a tooltip explaining the bypass. This situation typically occurs when a workbench is created through GitOps or the command-line interface without a queue assignment.

## Additional resources

-   [Manage ClusterQueues and LocalQueues outside the Operator](managing-queues-outside-the-operator.dita)
-   [Migrate to the Red Hat build of Kueue Operator](migrating-to-the-rhbok-operator.md)
-   [Red Hat build of Kueue documentation](https://docs.redhat.com/en/documentation/openshift_container_platform/latest/html/ai_workloads/red-hat-build-of-kueue)
-   [Kueue workload scheduling status for workbenches](../develop/kueue-workbench-scheduling-status.md)
