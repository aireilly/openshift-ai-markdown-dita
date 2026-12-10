---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Restore the default PVC size for your cluster {#restoring-the-default-pvc-size-for-your-cluster}

To change the size of resources utilized within your OpenShift AI cluster, you can restore the default size of your cluster’s persistent volume claim \(PVC\).

## Prerequisites

-   You have logged in to OpenShift AI as a user with OpenShift AI administrator privileges.

## Procedure

1.  From the OpenShift AI dashboard, click **Settings** → **Cluster settings**.

2.  Click **Restore Default** to restore the default PVC size of 20GiB.

3.  Click **Save changes**.


## Verification

-   New PVCs are created with the default storage size of 20 GiB.

## Additional resources

-   [Understanding persistent storage](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/storage/understanding-persistent-storage)
