---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Troubleshooting reference: Workbench scheduling {#troubleshooting-workbench-scheduling-issues}

When Kueue manages workload scheduling in a project, workbenches can display scheduling states that indicate issues requiring your attention. You can use the following symptom-action table to identify the cause of common scheduling issues and determine the appropriate action.

**Workbench scheduling issues**

<table>
<thead>
<tr><th>Symptom</th><th>Action</th></tr>
</thead>
<tbody>
<tr><td><p>Workbench shows "Manually removed from queue"</p></td><td><p>The <code>ClusterQueue</code> resource was stopped by an administrator. Contact your administrator to restart the queue.</p></td></tr>
<tr><td><p>Workbench shows "Deactivated"</p></td><td><p>The workload was deactivated by an administrator or an automated process. Contact your administrator to reactivate the workload.</p></td></tr>
<tr><td><p>Workbench shows "Admission check failed"</p></td><td><p>An admission check rejected the workload. Contact your administrator to investigate the admission check configuration.</p></td></tr>
<tr><td><p>Workbench shows raw eviction message about pods not ready</p></td><td><p>Pods failed readiness checks within the configured timeout. The workbench briefly enters the <code>Evicted</code> state and then typically transitions to the <code>Requeued</code> state. Check pod events for container startup errors, such as image pull failures or resource constraints.</p></td></tr>
<tr><td><p>Workbench shows "Paused by higher-priority job"</p></td><td><p>A higher-priority workload preempted this workbench. The workbench is automatically requeued. Wait for resources to become available.</p></td></tr>
<tr><td><p>Workbench shows "Waiting for quota in <i>&lt;queue&gt;</i> (attempt <i>&lt;N&gt;</i>, next retry at <i>&lt;time&gt;</i>)"</p></td><td><p>The system is automatically retrying. The retry count and next retry time are displayed. No action is required unless retries are exhausted.</p></td></tr>
<tr><td><p>Workbench shows anomaly warning icon</p></td><td><p>The workbench is not participating in Kueue scheduling. The workbench was created without a queue assignment, typically through GitOps or the command-line interface. Three conditions must all be true for the warning to appear: the Kueue feature is enabled globally, the project namespace has the <code>kueue.openshift.io/managed=true</code> label, and the workbench is missing the <code>kueue.x-k8s.io/queue-name</code> label. Re-create the workbench through the OpenShift AI dashboard with a Kueue-enabled hardware profile, or manually add the <code>kueue.x-k8s.io/queue-name</code> label to the notebook resource.</p></td></tr>
<tr><td><p>Queue position is not displayed</p></td><td><p>Your user account might lack RBAC access to the Kueue Visibility API. Queue position is silently omitted when the user does not have the <code>pending-workloads-lq-viewer-role</code><code>ClusterRole</code> resource. Contact your administrator to verify your RBAC configuration.</p></td></tr>
<tr><td><p>Workbench shows "Queue <i>&lt;queue&gt;</i> does not exist"</p></td><td><p>The <code>LocalQueue</code> referenced by the hardware profile does not exist in the project namespace. Contact your administrator to create the <code>LocalQueue</code>, or select a different hardware profile that references an existing <code>LocalQueue</code>.</p></td></tr>
<tr><td><p>Workbench shows "Unable to admit workload" or "Exceeded quota"</p></td><td><p>The workload cannot be admitted because resource quotas are exceeded or resource flavors are unavailable. Wait for resources to become available, or contact your administrator to adjust the quota configuration.</p></td></tr>
<tr><td><p>Workbench shows "Queue timed out"</p></td><td><p>The workload failed because the queue timed out before the workbench could be admitted. Contact your administrator to check the queue configuration and timeout settings.</p></td></tr>
</tbody>
</table>

!!! note
    Workbenches that are correctly managed by Kueue in steady state do not show any extra indicator. Only workbenches in a non-running scheduling state or workbenches that bypass Kueue display additional status information.

## Additional resources

-   [Kueue workbench scheduling states reference](#kueue-workbench-status-reference)
-   [Kueue workload scheduling status for workbenches](#kueue-workbench-scheduling-status)
-   [Troubleshooting common problems with Kueue](../administer/troubleshooting-common-problems-with-kueue.md)
