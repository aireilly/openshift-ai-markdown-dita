---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# View the status of distributed workloads {#viewing-the-status-of-distributed-workloads}

In OpenShift AI, you can view the status of all distributed workloads in the selected project. You can track the progress of the distributed workloads, and identify corrective action when necessary.

## Prerequisites

-   You have installed Red Hat OpenShift AI.
-   On the OpenShift cluster where OpenShift AI is installed, user workload monitoring is enabled.
-   You have logged in to Red Hat OpenShift AI.
-   Your project contains distributed workloads.

## Procedure

1.  In the OpenShift AI left navigation pane, click **Observe &amp; monitor** → **Workload metrics**.

2.  From the **Project** list, select the project that contains the distributed workloads that you want to monitor.

3.  Click the **Distributed workload status** tab.

4.  Optional: From the **Refresh interval** list, select a value to specify how frequently the graphs on the metrics page are refreshed to show the latest data.

    You can select one of these values: **15 seconds**, **30 seconds**, **1 minute**, **5 minutes**, **15 minutes**, **30 minutes**, **1 hour**, **2 hours**, or **1 day**.

5.  In the **Status overview** section, review a summary of the status of all distributed workloads in the selected project.

    The status can be **Pending**, **Inadmissible**, **Admitted**, **Running**, **Evicted**, **Succeeded**, or **Failed**.

6.  Scroll down to view the **Distributed workloads** table, which lists all of the distributed workloads in the selected project. The table provides the priority, status, creation date, and latest message for each distributed workload.

    The latest message provides more information about the current status of the distributed workload. Review the latest message to identify any corrective action needed. For example, a distributed workload might be **Inadmissible** because the requested resources exceed the available resources. In such cases, you can either reconfigure the distributed workload to reduce the requested resources, or reconfigure the cluster queue for the project to increase the resource quota.


## Verification

On the **Distributed workload status** tab, the graph provides a summarized view of the status of all distributed workloads in the selected project, and the table provides more details about the status of each distributed workload.
