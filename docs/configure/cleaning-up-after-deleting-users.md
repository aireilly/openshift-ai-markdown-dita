---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Clean up after deleting users {#cleaning-up-after-deleting-users}

After you remove a user’s access to Red Hat OpenShift AI, you must also delete the configuration files for the user from OpenShift. Red Hat recommends that you back up the user’s data before removing their configuration files.

## Prerequisites

-   \(Optional\) If you want to completely remove the user’s access to OpenShift AI, you have removed their credentials from your identity provider.
-   You have backed up the user’s storage data.
-   You have logged in to the OpenShift web console as a user with the `cluster-admin` role.

## Procedure

1.  Delete the user’s persistent volume claim \(PVC\).

    1.  Click **Storage** → **PersistentVolumeClaims**.

    2.  If it is not already selected, select the default workbench project \(`rhods-notebooks` or your custom workbench namespace\) from the project list.

    3.  Locate the `jupyter-nb-<username>` PVC.

        Replace `<username>` with the relevant user name.

    4.  Click the action menu \(⋮\) and select **Delete PersistentVolumeClaim** from the list.

        The **Delete PersistentVolumeClaim** dialog opens.

    5.  Inspect the dialog and confirm that you are deleting the correct PVC.

    6.  Click **Delete**.

2.  Delete the user’s ConfigMap.

    1.  Click **Workloads** → **ConfigMaps**.

    2.  If it is not already selected, select the default workbench project \(`rhods-notebooks` or your custom workbench namespace\) from the project list.

    3.  Locate the `jupyterhub-singleuser-profile-<username>` ConfigMap.

        Replace `<username>` with the relevant user name.

    4.  Click the action menu \(⋮\) and select **Delete ConfigMap** from the list.

        The **Delete ConfigMap** dialog opens.

    5.  Inspect the dialog and confirm that you are deleting the correct ConfigMap.

    6.  Click **Delete**.


## Verification

-   The user cannot access OpenShift AI and sees an "Access permission needed" message if they try.
-   The user’s single-user profile, persistent volume claim \(PVC\), and ConfigMap are not visible in OpenShift.
