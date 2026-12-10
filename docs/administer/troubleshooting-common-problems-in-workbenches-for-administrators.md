---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Troubleshooting reference: Workbenches for administrators {#troubleshooting-common-problems-in-workbenches-for-administrators}

If your users are experiencing errors in Red Hat OpenShift AI relating to Jupyter, their Jupyter notebooks, or their workbench, read this section to understand what could be causing the problem, and how to resolve the problem.

If you cannot see the problem here or in the release notes, contact Red Hat Support.

## A user receives a **404: Page not found** error when logging in to Jupyter {#_a_user_receives_a_404_page_not_found_error_when_logging_in_to_jupyter .section}

**Problem** If you have configured OpenShift AI user groups, the user name might not be added to the default user group for OpenShift AI.

**Diagnosis** Check whether the user is part of the default user group.

1.  Find the names of groups allowed access to Jupyter.
    1.  Log in to the OpenShift web console.
    2.  Click **User Management** → **Groups**.
    3.  Click the name of your user group, for example, `rhods-users`.

        The **Group details** page for that group is displayed.

2.  Click the **Details** tab for the group and confirm that the **Users** section for the relevant group contains the users who have permission to access Jupyter.

**Resolution** \* If the user is not added to any of the groups with permission access to Jupyter, follow [Add users to OpenShift AI user groups](../configure/adding-users-to-user-groups.md) to add them. \* If the user is already added to a group with permission to access Jupyter, contact Red Hat Support.

## A user’s workbench does not start {#_a_users_workbench_does_not_start .section}

**Problem** The OpenShift cluster that hosts the user’s workbench might not have access to enough resources, or the workbench pod may have failed.

**Diagnosis** . Log in to the OpenShift web console. . Delete and restart the workbench pod for this user. .. Click **Workloads** → **Pods** and set the **Project** to `rhods-notebooks` or your custom workbench namespace. .. Search for the workbench pod that belongs to this user, for example, `jupyter-nb-<username>-*`.

\+ If the workbench pod exists, an intermittent failure might have occurred in the workbench pod.

\+ If the workbench pod for the user does not exist, continue with diagnosis. . Check the resources currently available in the OpenShift cluster against the resources required by the selected workbench image.

\+ If worker nodes with sufficient CPU and RAM are available for scheduling in the cluster, continue with diagnosis. . Check the state of the workbench pod.

**Resolution** \* If there was an intermittent failure of the workbench pod: .. Delete the workbench pod that belongs to the user. .. Ask the user to start their workbench again. \* If the workbench does not have sufficient resources to run the selected workbench image, either add more resources to the OpenShift cluster, or choose a smaller image size. \* If the workbench pod is in a **FAILED** state: .. Retrieve the logs for the `jupyter-nb-*` pod and send them to Red Hat Support for further evaluation. .. Delete the `jupyter-nb-*` pod. \* If none of the previous resolutions apply, contact Red Hat Support.

## The user receives a **database or disk is full** error or a **no space left on device** error when they run notebook cells {#_the_user_receives_a_database_or_disk_is_full_error_or_a_no_space_left_on_device_error_when_they_run_notebook_cells .section}

**Problem** The user might have run out of storage space on their workbench.

**Diagnosis** . Log in to Jupyter and start the workbench that belongs to the user having problems. If the workbench does not start, follow these steps to check whether the user has run out of storage space: .. Log in to the OpenShift web console. .. Click **Workloads** → **Pods** and set the **Project** to `rhods-notebooks` or your custom workbench namespace. .. Click the workbench pod that belongs to this user, for example, `jupyter-nb-<idp>-<username>-*`. .. Click **Logs**. The user has exceeded their available capacity if you see lines similar to the following:

\+

```
Unexpected error while saving file: XXXX database or disk is full
```

**Resolution** \* Increase the user’s available storage by expanding their persistent volume: [Expanding persistent volumes](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/storage/expanding-persistent-volumes) \* Work with the user to identify files that can be deleted from the `/opt/app-root/src` directory on their workbench to free up their existing storage space.

!!! note
    When you delete files using the JupyterLab file explorer, the files move to the hidden `/opt/app-root/src/.local/share/Trash/files` folder in the persistent storage for the workbench. To free up storage space for workbenches, you must permanently delete these files.
