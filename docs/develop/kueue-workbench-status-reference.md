---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Kueue workbench scheduling states reference {#kueue-workbench-status-reference}

When Kueue manages workload scheduling in a project, the **Status** column on the **Workbenches** tab of the **Project details** page displays Kueue-derived scheduling states. Additional scheduling details appear in the startup progress modal under the **Pod assigned** section when you click the status icon. Each state includes a human-readable message, a visual indicator, and guidance on what action to take.

## Scheduling states {#_scheduling_states .section}

The following table lists Kueue workload scheduling states that can appear for workbenches, along with their display text, visual indicators, and recommended actions. Unless noted otherwise, each state appears in the **Status** column on the **Workbenches** tab.

**Kueue workbench scheduling states**

<table>
<thead>
<tr><th>State</th><th>Display message</th><th>Indicator</th><th>Recommended action</th></tr>
</thead>
<tbody>
<tr><td><p>Queued</p></td><td><p>"Waiting for quota in <i>&lt;queue&gt;</i>"</p></td><td><p>Gray clock icon</p></td><td><p>Wait for resources to become available. Check your queue position for an estimate.</p></td></tr>
<tr><td><p>Admitted</p></td><td><p>"Starting"</p></td><td><p>Blue spinner icon</p></td><td><p>The workload has been accepted by the queue and resources are being provisioned. The status column shows "Starting" rather than a Kueue-specific label. No action required.</p></td></tr>
<tr><td><p>Running</p></td><td><p>"Ready"</p></td><td><p>Green check icon</p></td><td><p>The workbench is actively running. The status column shows the standard "Ready" label rather than a Kueue-specific label.</p></td></tr>
<tr><td><p>Preempted</p></td><td><p>"Paused by higher-priority job"</p></td><td><p>Yellow warning icon</p></td><td><p>A higher-priority workload displaced this workbench. The workbench is automatically requeued. Wait for resources to become available.</p></td></tr>
<tr><td><p>Evicted (<code>ClusterQueue</code> stopped)</p></td><td><p>"Manually removed from queue"</p></td><td><p>Yellow warning icon</p></td><td><p>The <code>ClusterQueue</code> resource was stopped by an administrator. Contact your administrator.</p></td></tr>
<tr><td><p>Evicted (Deactivated)</p></td><td><p>"Deactivated"</p></td><td><p>Yellow warning icon</p></td><td><p>The workload was deactivated. Contact your administrator.</p></td></tr>
<tr><td><p>Evicted (Admission check failed)</p></td><td><p>"Admission check failed"</p></td><td><p>Yellow warning icon</p></td><td><p>An admission check failed. Contact your administrator.</p></td></tr>
<tr><td><p>Evicted (Pods not ready)</p></td><td><p>Raw Kueue message</p></td><td><p>Yellow warning icon</p></td><td><p>Pods failed readiness checks within the configured timeout. The workbench briefly enters the <code>Evicted</code> state and then typically transitions to the <code>Requeued</code> state. Check pod events for container startup errors.</p></td></tr>
<tr><td><p>Requeued</p></td><td><p>"Waiting for quota in <i>&lt;queue&gt;</i> (attempt <i>&lt;N&gt;</i>, next retry at <i>&lt;time&gt;</i>)"</p></td><td><p>Gray clock icon</p></td><td><p>The system is automatically retrying. The retry count and next retry time are displayed. No action required unless retries are exhausted.</p></td></tr>
<tr><td><p>Inadmissible (Queue does not exist)</p></td><td><p>"Queue <i>&lt;queue&gt;</i> does not exist"</p></td><td><p>Yellow warning icon</p></td><td><p>The <code>LocalQueue</code> referenced by the hardware profile does not exist in the project namespace. Contact your administrator to create the <code>LocalQueue</code>.</p></td></tr>
<tr><td><p>Inadmissible (Other)</p></td><td><p>"Unable to admit workload to <i>&lt;queue&gt;</i>" or "Exceeded quota for <i>&lt;queue&gt;</i>"</p></td><td><p>Yellow warning icon</p></td><td><p>The workload cannot be admitted. Check quota limits or contact your administrator.</p></td></tr>
<tr><td><p>Admission check (modal only)</p></td><td><p>"Waiting for admission check to complete" or "Waiting for admission check: <i>&lt;details&gt;</i>"</p></td><td><p>Blue spinner icon</p></td><td><p>Displayed in the startup progress modal under <b>Pod assigned</b>, not in the <b>Status</b> column. An admission check is in progress. When Kueue provides additional context, the message includes the details. No action required.</p></td></tr>
<tr><td><p>Blocked on preemption gates (modal only)</p></td><td><p>"Admitted but waiting for preemption gates to clear"</p></td><td><p>Blue spinner icon</p></td><td><p>Displayed in the startup progress modal under <b>Pod assigned</b>, not in the <b>Status</b> column. The workload has been admitted but preemption gates must clear before the workbench can start. No action required.</p></td></tr>
<tr><td><p>Complete</p></td><td><p>"Complete"</p></td><td><p>Green check icon</p></td><td><p>The workload completed successfully.</p></td></tr>
<tr><td><p>Failed</p></td><td><p>"Exceeded quota for <i>&lt;queue&gt;</i>" or "Queue <i>&lt;queue&gt;</i> does not exist" or "Queue timed out" or raw Kueue message</p></td><td><p>Red error icon</p></td><td><p>The workload failed. Review the error message for details.</p></td></tr>
</tbody>
</table>

## Anomaly warning indicator {#_anomaly_warning_indicator .section}

An exclamation triangle warning icon is displayed on workbench rows that are missing the `kueue.x-k8s.io/queue-name` label in a Kueue-managed namespace. The tooltip reads: "This workbench is not managed by Kueue. It was created without a queue assignment and will bypass queue-based resource management in this Kueue-enabled project."

To resolve the anomaly warning, re-create the workbench through the OpenShift AI dashboard with a Kueue-enabled hardware profile, or manually add the `kueue.x-k8s.io/queue-name` label to the notebook resource.

## Queue position visibility {#_queue_position_visibility .section}

Queue position is displayed inline in the status text when all of the following conditions are met:

-   The workbench is in a **Queued** state.
-   The user has RBAC access to the Kueue Visibility API \(`visibility.kueue.x-k8s.io`\).
-   The `pending-workloads-lq-viewer-role``ClusterRole` is assigned.

This `ClusterRole` is aggregated to the standard Kubernetes `batch-user`, `view`, `admin`, and `edit` roles.

When RBAC access is not available, queue position is silently omitted and no error message is displayed.

## Toast notifications {#_toast_notifications .section}

Toast notifications are displayed when a workbench transitions to the following states:

-   **Evicted**: includes the workbench name, timestamp, and eviction reason.
-   **Preempted**: includes the workbench name and timestamp, and indicates that the workbench has reentered the queue.
-   **Failed**: includes the workbench name and the failure message.

## Fallback behavior {#_fallback_behavior .section}

If the Kueue workload condition type is unrecognized, the raw Kueue message is displayed. The status display never shows a blank state.

## Additional resources

-   [Kueue workload scheduling status for workbenches](#kueue-workbench-scheduling-status)
-   [Troubleshooting workbench scheduling issues](#troubleshooting-workbench-scheduling-issues)
