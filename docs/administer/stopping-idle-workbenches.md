---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Stop idle workbenches {#stopping-idle-workbenches}

You can reduce resource usage in your OpenShift AI deployment by stopping workbenches that have been idle \(without logged in users\) for a period of time. This is useful when resource demand in the cluster is high. By default, idle workbenches are not stopped after a specific time limit.

## Prerequisites

-   You have logged in to OpenShift AI as a user with OpenShift AI administrator privileges.

## About this task

!!! note
    If you have configured your cluster settings to disconnect all users from a cluster after a specified time limit, then this setting takes precedence over the idle workbench time limit. Users are logged out of the cluster when their session duration reaches the cluster-wide time limit.

## Procedure

1.  From the OpenShift AI dashboard, click **Settings** → **Cluster settings**.

2.  Under **Idle workbench timeout**, select **Stop idle workbenches after defined period**.

3.  Enter a time limit, in **hours** and **minutes**, for when idle workbenches are stopped.

4.  Click **Save changes**.


## Verification

-   In OpenShift, go to **Workloads** → **ConfigMaps** and open the `notebook-controller-culler-config` ConfigMap in the `redhat-ods-applications` project to verify that it contains the following culling configuration settings:
    -   `ENABLE_CULLING`: Specifies if the culling feature is enabled or disabled \(this is `false` by default\).
    -   `IDLENESS_CHECK_PERIOD`: The polling frequency to check for a notebook’s last known activity \(in minutes\).
    -   `CULL_IDLE_TIME`: The maximum allotted time to scale an inactive notebook to zero \(in minutes\).
-   Idle workbenches stop at the time limit that you set.
