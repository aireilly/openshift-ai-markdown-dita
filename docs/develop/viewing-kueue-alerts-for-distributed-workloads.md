---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# View Kueue alerts for distributed workloads {#viewing-kueue-alerts-for-distributed-workloads}

In OpenShift AI, you can view Kueue alerts for your cluster. Each alert provides a link to a *runbook*. The runbook provides instructions on how to resolve the situation that triggered the alert.

## Prerequisites

-   You have logged in to OpenShift with the `cluster-admin` role.
-   You can access a data science cluster that is configured to run distributed workloads as described in [Managing distributed workloads](../administer/managing-distributed-workloads.md).
-   You can access a project that contains a workbench, and the workbench is running a default workbench image that contains the CodeFlare SDK, for example, the **Standard Data Science** workbench. For information about projects and workbenches, see [Working on projects](header-rhoai-3-set-up-your-development-environment.md).
-   You have logged in to Red Hat OpenShift AI.
-   Your project contains distributed workloads.

## Procedure

1.  In the OpenShift console, in the **Administrator** perspective, click **Observe** → **Alerting**.

2.  Click the **Alerting rules** tab to view a list of alerting rules for default and user-defined projects.

    -   The **Severity** column indicates whether the alert is informational, a warning, or critical.
    -   The **Alert state** column indicates whether a rule is currently firing.
3.  Click the name of an alerting rule to see more details, such as the condition that triggers the alert. The following table summarizes the alerting rules for Kueue resources.

    **Alerting rules for Kueue resources**

    <table>
    <thead>
    <tr><th>Severity</th><th>Name</th><th>Alert condition</th></tr>
    </thead>
    <tbody>
    <tr><td><p><b>Critical</b></p></td><td><p><code>KueuePodDown</code></p></td><td><p>The Kueue pod is not ready for a period of 5 minutes.</p></td></tr>
    <tr><td><p><b>Info</b></p></td><td><p><code>LowClusterQueueResourceUsage</code></p></td><td><p>Resource usage in the cluster queue is below 20% of its nominal quota for more than 1 day. Resource usage refers to any resources listed in the cluster queue, such as CPU, memory, and so on.</p></td></tr>
    <tr><td><p><b>Info</b></p></td><td><p><code>ResourceReservationExceedsQuota</code></p></td><td><p>Resource reservation is 10 times the available quota in the cluster queue. Resource reservation refers to any resources listed in the cluster queue, such as CPU, memory, and so on.</p></td></tr>
    <tr><td><p><b>Info</b></p></td><td><p><code>PendingWorkloadPods</code></p></td><td><p>A pod has been in a <code>Pending</code> state for more than 3 days.</p></td></tr>
    </tbody>
    </table>

4.  If the **Alert state** of an alerting rule is set to **Firing**, complete the following steps:

    1.  Click **Observe** → **Alerting** and then click the **Alerts** tab.

    2.  Click each alert for the firing rule, to see more details. Note that a separate alert is fired for each resource type affected by the alerting rule.

    3.  On the alert details page, in the **Runbook** section, click the link to open a GitHub page that provides troubleshooting information.

    4.  Complete the runbook steps to identify the cause of the alert and resolve the situation.


## Verification

After you resolve the cause of the alert, the alerting rule stops firing.
