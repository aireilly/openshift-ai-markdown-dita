---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Kueue workload scheduling status for workbenches {#kueue-workbench-scheduling-status}

When Kueue manages workload scheduling in a project, the **Workbenches** tab on the **Project details** page displays scheduling states that reflect the current Kueue status of each workbench. You can use these states to determine whether a workbench is waiting for resources, has been admitted to a queue, or requires attention due to an eviction or configuration issue.

Kueue workload scheduling applies to projects where the namespace has the `kueue.openshift.io/managed=true` label and Kueue is enabled in the OpenShift AI dashboard. In these projects, workbench workloads are submitted to the Kueue queue-based scheduling system, and the **Status** column on the **Workbenches** tab shows Kueue-derived states such as **Queued**, **Inadmissible**, **Preempted**, **Evicted**, and **Requeued** instead of only **Starting** and **Ready**. When a workbench is admitted by Kueue, the status column shows **Starting** rather than a Kueue-specific label.

## Startup progress modal {#_startup_progress_modal .section}

The startup progress modal provides detailed visibility into the workbench startup process, using a tree-based view that dynamically derives steps from the workbench pod specification and shows per-container startup progress.

The modal includes the following features:

-   The modal title displays the workbench display name.
-   Container steps are derived from the pod specification, so the view adapts to each workbench configuration.
-   An authentication proxy step is displayed only when the authentication proxy sidecar is present.
-   A Kueue admission sub-step is displayed under the **Pod assigned** node, showing the current Kueue state with a human-readable message.

You can use the **Progress** and **Events log** tabs in the modal for additional detail about the startup process. In Kueue-managed projects, a **Resources** tab is also displayed, showing cluster queue and quota consumption information.

## Queue position display {#_queue_position_display .section}

When a workbench is in a **Queued** state, the status text can include your position in the local queue, displayed as a suffix such as "1st in my-queue" or "3rd in my-queue", where position 1 means the workbench is next to be admitted.

Queue position requires access to the Kueue Visibility API \(`visibility.kueue.x-k8s.io`\). The `pending-workloads-lq-viewer-role``ClusterRole` provides the necessary permissions and is aggregated to the standard Kubernetes `batch-user`, `view`, `admin`, and `edit` roles.

If your user account does not have role-based access control \(RBAC\) access to the Visibility API, the queue position is silently omitted from the status display and no error message is shown.

## Project-level Kueue indicator {#_project_level_kueue_indicator .section}

When a project namespace has the `kueue.openshift.io/managed=true` label and Kueue is enabled, an informational banner is displayed on the project details page confirming that the project uses queue-based scheduling. The banner is dismissible.

## Anomaly warning for workbenches bypassing Kueue {#_anomaly_warning_for_workbenches_bypassing_kueue .section}

A warning indicator is displayed on workbench rows in the workbenches overview when a workbench bypasses Kueue scheduling in a Kueue-managed project. This situation occurs when all three of the following conditions are true:

-   The Kueue feature is enabled globally in the OpenShift AI dashboard.
-   The project namespace has the `kueue.openshift.io/managed=true` label.
-   The workbench is missing the `kueue.x-k8s.io/queue-name` label.

Workbenches that bypass Kueue are typically created through GitOps or the command-line interface without a queue assignment and do not participate in queue-based resource management.

To resolve the anomaly warning, re-create the workbench through the OpenShift AI dashboard with a Kueue-enabled hardware profile, or manually add the `kueue.x-k8s.io/queue-name` label to the notebook resource.

!!! note
    Workbenches that are correctly managed by Kueue do not show any extra indicator. Only workbenches that bypass Kueue in a Kueue-managed namespace display the anomaly warning.

## Additional resources

-   [Kueue workbench scheduling states reference](#kueue-workbench-status-reference)
-   [View workbench scheduling status](#viewing-workbench-scheduling-status)
-   [Troubleshooting workbench scheduling issues](#troubleshooting-workbench-scheduling-issues)
-   [Kueue workload management](../administer/overview-of-managing-workloads-with-kueue.md)
