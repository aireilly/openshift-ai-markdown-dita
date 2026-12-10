---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Add a connection to your project {#adding-a-connection-to-your-project}

You can enhance your project by adding a connection that contains the configuration parameters needed to connect to a data source or sink.

## Prerequisites

-   You have logged in to Red Hat OpenShift AI.
-   You have created a project that you can add a connection to.
-   You have access to S3-compatible object storage, URI-based repository, or OCI-compliant registry.
-   If you intend to add the connection to an existing workbench, you have saved any data in the workbench to avoid losing work.
-   If you want to verify connections before saving, your OpenShift AI administrator has enabled the connection verification feature flag: `spec.dashboardConfig.connectionTest: true` in the `OdhDashboardConfig` custom resource. Connection verification is a Technology Preview feature.

## About this task

When you want to work with a very large data sets, you can store your data in an Open Container Initiative \(OCI\)-compliant registry, S3-compatible object storage bucket, or a URI-based repository, so that you do not fill up your local storage. You also have the option of associating the connection with an existing workbench that does not already have a connection.

## Procedure

1.  From the OpenShift AI dashboard, click **Projects**.

    The **Projects** page opens.

2.  Click the name of the project that you want to add a connection to.

    A project details page opens.

3.  Click the **Connections** tab.

4.  Click **Add connection**.

5.  In the **Add connection** modal, select a **Connection type**. The **OCI-compliant registry**, **S3 compatible object storage**, and **URI** options are pre-installed connection types. Additional options might be available if your OpenShift AI administrator added them.

    The **Add connection** form opens with fields specific to the connection type that you selected.

6.  Enter a unique name for the connection.

    A resource name is generated based on the name of the connection. A resource name is the label for the underlying resource in OpenShift.

7.  Optional: Edit the default resource name. Note that you cannot change the resource name after you create the connection.

8.  Optional: Provide a description of the connection.

9.  Complete the form depending on the connection type that you selected. For example:

    1.  If you selected **S3 compatible object storage** as the connection type, configure the connection details:

        <div>

        1.  In the **Access key** field, enter the access key ID for the S3-compatible object storage provider.
        2.  In the **Secret key** field, enter the secret access key for the S3-compatible object storage account that you specified.

            !!! important
                To maintain security boundaries, use unique AWS credentials for each project. Do not share AWS access keys or secret keys across multiple projects. Configure IAM roles and users with policies that grant access only to the specific S3 bucket for the project. Using shared credentials with broad permissions violates the principle of least privilege and can allow unauthorized cross-project data access.

        3.  In the **Endpoint** field, enter the endpoint of your S3-compatible object storage bucket.

            !!! note
                Make sure to use the appropriate endpoint format. Improper formatting might cause connection errors or restrict access to storage resources. For more information about how to format object storage endpoints, see [Overview of object storage endpoints](../configure/overview-of-object-storage-endpoints.md).

        4.  In the **Region** field, enter the default region of your S3-compatible object storage account.
        5.  In the **Bucket** field, enter the name of your S3-compatible object storage bucket.
        6.  Click **Create**.

        </div>
    2.  If you selected **URI** in the preceding step, in the **URI** field, enter the Uniform Resource Identifier \(URI\).

    3.  If you selected **OCI-compliant registry** in the preceding step, in the **OCI storage location** field, enter the URI.

10. Optional: Click **Verify connection** to confirm that the connection credentials are valid and the endpoint is reachable before saving. Wait for the status to show **Verified** or **Verification failed**.

    !!! important
        Verifying connections is a Technology Preview feature only. Technology Preview features are not supported with Red Hat production service level agreements \(SLAs\) and might not be functionally complete. Red Hat does not recommend using them in production. These features provide early access to upcoming product features, enabling customers to test functionality and provide feedback during the development process.

        For more information about the support scope of Red Hat Technology Preview features, see [Technology Preview Features Support Scope](https://access.redhat.com/support/offerings/techpreview/).

    !!! note
        On disconnected OpenShift clusters, verification of connections to external endpoints times out because outbound network access is unavailable. Connections to services that are internal to the cluster, such as on-cluster S3-compatible storage, can still be verified.

11. Click **Add connection**.


## Verification

-   The connection that you added is displayed on the **Connections** tab for the project.
-   The **Status** column on the **Connections** tab shows the verification status of the connection.
