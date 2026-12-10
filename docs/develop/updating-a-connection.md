---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Update a connection {#updating-a-connection}

You can edit the configuration of an existing connection as described in this procedure.

## Prerequisites

-   You have logged in to Red Hat OpenShift AI.
-   You have created a project, created a workbench, and you have defined a connection.
-   If you want to verify connections, your OpenShift AI administrator has enabled the connection verification feature flag: `spec.dashboardConfig.connectionTest: true` in the `OdhDashboardConfig` custom resource. Connection verification is a Technology Preview feature.

## About this task

!!! note
    Any changes that you make to a connection are not applied to dependent resources \(for example, a workbench\) until those resources are restarted, redeployed, or otherwise regenerated.

## Procedure

1.  From the OpenShift AI dashboard, click **Projects**.

    The **Projects** page opens.

2.  Click the name of the project that contains the connection that you want to change.

    A project details page opens.

3.  Click the **Connections** tab.

4.  Click the action menu \(**⋮**\) beside the connection that you want to change and then click **Edit**.

    The **Edit connection** form opens.

5.  Make your changes.

6.  Optional: Click **Verify connection** to confirm that the updated connection credentials are valid and the endpoint is reachable. Wait for the status to show **Verified** or **Verification failed**.

    !!! important
        Verifying connections is a Technology Preview feature only. Technology Preview features are not supported with Red Hat production service level agreements \(SLAs\) and might not be functionally complete. Red Hat does not recommend using them in production. These features provide early access to upcoming product features, enabling customers to test functionality and provide feedback during the development process.

        For more information about the support scope of Red Hat Technology Preview features, see [Technology Preview Features Support Scope](https://access.redhat.com/support/offerings/techpreview/).

    !!! note
        On disconnected OpenShift clusters, verification of connections to external endpoints times out because outbound network access is unavailable. Connections to services that are internal to the cluster, such as on-cluster S3-compatible storage, can still be verified.

7.  Click **Save**.


## Verification

-   The updated connection is displayed on the **Connections** tab for the project.
-   The **Status** column on the **Connections** tab shows the verification status of the connection.

    You can also verify a connection from the **Connections** tab by clicking the action menu \(**⋮**\) beside the connection and then clicking **Verify**.
