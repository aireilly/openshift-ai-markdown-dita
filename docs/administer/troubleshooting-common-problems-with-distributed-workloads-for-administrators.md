---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Troubleshooting reference: Distributed workloads for administrators {#troubleshooting-common-problems-with-distributed-workloads-for-administrators}

If your users are experiencing errors in Red Hat OpenShift AI relating to distributed workloads, read this section to understand what could be causing the problem, and how to resolve the problem.

If the problem is not documented here or in the release notes, contact Red Hat Support.

## A user’s Ray cluster is in a suspended state {#_a_users_ray_cluster_is_in_a_suspended_state .section}

**Problem**

The resource quota specified in the cluster queue configuration might be insufficient, or the resource flavor might not yet be created.

**Diagnosis**

The user’s Ray cluster head pod or worker pods remain in a suspended state. Check the status of the `Workload` resource that is created with the `RayCluster` resource. The `status.conditions.message` field provides the reason for the suspended state, as shown in the following example:

```bash
status:
 conditions:
   - lastTransitionTime: '2024-05-29T13:05:09Z'
     message: 'couldn''t assign flavors to pod set small-group-jobtest12: insufficient quota for nvidia.com/gpu in flavor default-flavor in ClusterQueue'
```

**Resolution**

1.  Check whether the resource flavor is created, as follows:
    1.  In the OpenShift console, select the user’s project from the **Project** list.
    2.  Click **Home → Search**, and from the **Resources** list, select **ResourceFlavor**.
    3.  If necessary, create the resource flavor.
2.  Check the cluster queue configuration in the user’s code, to ensure that the resources that they requested are within the limits defined for the project.
3.  If necessary, increase the resource quota.

For information about configuring resource flavors and quotas, see [Configuring quota management for distributed workloads](configuring-quota-management-for-distributed-workloads.md).

## A user’s Ray cluster is in a failed state {#_a_users_ray_cluster_is_in_a_failed_state .section}

**Problem**

The user might have insufficient resources.

**Diagnosis**

The user’s Ray cluster head pod or worker pods are not running. When a Ray cluster is created, it initially enters a `failed` state. This failed state usually resolves after the reconciliation process completes and the Ray cluster pods are running.

**Resolution**

If the failed state persists, complete the following steps:

1.  In the OpenShift console, select the user’s project from the **Project** list.
2.  Click **Workloads → Pods**.
3.  Click the user’s pod name to open the pod details page.
4.  Click the **Events** tab, and review the pod events to identify the cause of the problem.
5.  Check the status of the `Workload` resource that is created with the `RayCluster` resource. The `status.conditions.message` field provides the reason for the failed state.

## A user’s Ray cluster does not start {#_a_users_ray_cluster_does_not_start .section}

**Problem**

After the user runs the `cluster.apply()` command, when they run either the `cluster.details()` command or the `cluster.status()` command, the Ray cluster status remains as `Starting` instead of changing to `Ready`. No pods are created.

**Diagnosis**

Check the status of the `Workload` resource that is created with the `RayCluster` resource. The `status.conditions.message` field provides the reason for remaining in the `Starting` state. Similarly, check the `status.conditions.message` field for the `RayCluster` resource.

**Resolution**

1.  In the OpenShift console, select the user’s project from the **Project** list.
2.  Click **Workloads → Pods**.
3.  Verify that the KubeRay pod is running. If necessary, restart the KubeRay pod.
4.  Review the logs for the KubeRay pod to identify errors.

## A user cannot create a Ray cluster or submit jobs {#_a_user_cannot_create_a_ray_cluster_or_submit_jobs .section}

**Problem**

After the user runs the `cluster.apply()` command, an error similar to the following text is shown:

```bash
RuntimeError: Failed to get RayCluster CustomResourceDefinition: (403)
Reason: Forbidden
HTTP response body: {"kind":"Status","apiVersion":"v1","metadata":{},"status":"Failure","message":"rayclusters.ray.io is forbidden: User \"system:serviceaccount:regularuser-project:regularuser-workbench\" cannot list resource \"rayclusters\" in API group \"ray.io\" in the namespace \"regularuser-project\"","reason":"Forbidden","details":{"group":"ray.io","kind":"rayclusters"},"code":403}
```

**Diagnosis**

The correct OpenShift login credentials are not specified in the `TokenAuthentication` section of the user’s notebook code.

**Resolution**

1.  Advise the user to identify and specify the correct OpenShift login credentials as follows:
    1.  In the OpenShift console header, click your username and click **Copy login command**.
    2.  In the new tab that opens, log in as the user whose credentials you want to use.
    3.  Click **Display Token**.
    4.  From the **Log in with this token** section, copy the `token` and `server` values.
    5.  Specify the copied `token` and `server` values in your notebook code as follows:

        ```bash
        auth = TokenAuthentication(
            token = "<token>",
            server = "<server>",
            skip_tls=False
        )
        auth.login()
        ```

2.  Verify that the user has the correct permissions and is part of the `rhods-users` group.

## Additional resources

-   [Troubleshooting distributed workloads for users](../develop/troubleshooting-common-problems-with-distributed-workloads-for-users.md)
-   [Troubleshooting common problems with Kueue](troubleshooting-common-problems-with-kueue.md)
