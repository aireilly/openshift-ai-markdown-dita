---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Configure the default PVC size for your cluster {#configuring-the-default-pvc-size-for-your-cluster}

To configure how resources are claimed within your OpenShift AI cluster, you can change the default size of the cluster’s persistent volume claim \(PVC\) ensuring that the storage requested matches your common storage workflow. PVCs are requests for resources in your cluster and also act as claim checks to the resource.

## Prerequisites

-   You have logged in to OpenShift AI as a user with OpenShift AI administrator privileges.

!!! note
    Changing the PVC setting restarts the workbench pod and makes it unavailable for up to 30 seconds. As a workaround, it is recommended that you perform this action outside of your organization’s typical working day.

## Procedure

1.  From the OpenShift AI dashboard, click **Settings** → **Cluster settings**.

2.  Under **PVC size**, enter a new size in gibibytes or mebibytes.

3.  Click **Save changes**.


## Verification

-   New PVCs are created with the default storage size that you configured.

## Additional resources

-   [Understanding persistent storage](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/storage/understanding-persistent-storage)
