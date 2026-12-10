---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Troubleshooting distributed workloads for users {#troubleshooting-common-problems-with-distributed-workloads-for-users}

If you are experiencing errors in Red Hat OpenShift AI relating to distributed workloads, read this section to understand what could be causing the problem, and how to resolve the problem.

If the problem is not documented here or in the release notes, contact Red Hat Support.

## My Ray cluster is in a suspended state {#_my_ray_cluster_is_in_a_suspended_state .section}

**Problem**

The resource quota specified in the cluster queue configuration might be insufficient, or the resource flavor might not yet be created.

**Diagnosis**

The Ray cluster head pod or worker pods remain in a suspended state.

**Resolution**

1.  In the OpenShift console, select your project from the **Project** list.
2.  Check the workload resource:
    1.  Click **Search**, and from the **Resources** list, select **Workload**.
    2.  Select the workload resource that is created with the Ray cluster resource, and click the **YAML** tab.
    3.  Check the text in the `status.conditions.message` field, which provides the reason for the suspended state, as shown in the following example:

        ```bash
        status:
         conditions:
           - lastTransitionTime: '2024-05-29T13:05:09Z'
             message: 'couldn''t assign flavors to pod set small-group-jobtest12: insufficient quota for nvidia.com/gpu in flavor default-flavor in ClusterQueue'
        ```

3.  Check the Ray cluster resource:
    1.  Click **Search**, and from the **Resources** list, select **RayCluster**.
    2.  Select the Ray cluster resource, and click the **YAML** tab.
    3.  Check the text in the `status.conditions.message` field.
4.  Check the cluster queue resource:
    1.  Click **Search**, and from the **Resources** list, select **ClusterQueue**.
    2.  Check your cluster queue configuration to ensure that the resources that you requested are within the limits defined for the project.
    3.  Either reduce your requested resources, or contact your administrator to request more resources.

## My Ray cluster is in a failed state {#_my_ray_cluster_is_in_a_failed_state .section}

**Problem**

You might have insufficient resources.

**Diagnosis**

The Ray cluster head pod or worker pods are not running. When a Ray cluster is created, it initially enters a `failed` state. This failed state usually resolves after the reconciliation process completes and the Ray cluster pods are running.

**Resolution**

If the failed state persists, complete the following steps:

1.  In the OpenShift console, select your project from the **Project** list.
2.  Click **Search**, and from the **Resources** list, select **Pod**.
3.  Click your pod name to open the pod details page.
4.  Click the **Events** tab, and review the pod events to identify the cause of the problem.
5.  If you cannot resolve the problem, contact your administrator to request assistance.

## I see a "failed to call webhook" error message for Kueue {#_i_see_a_failed_to_call_webhook_error_message_for_kueue .section}

**Problem**

After you run the `cluster.apply()` command, the following error is shown:

```bash
ApiException: (500)
Reason: Internal Server Error
HTTP response body: {"kind":"Status","apiVersion":"v1","metadata":{},"status":"Failure","message":"Internal error occurred: failed calling webhook \"mraycluster.kb.io\": failed to call webhook: Post \"https://kueue-webhook-service.redhat-ods-applications.svc:443/mutate-ray-io-v1-raycluster?timeout=10s\": no endpoints available for service \"kueue-webhook-service\"","reason":"InternalError","details":{"causes":[{"message":"failed calling webhook \"mraycluster.kb.io\": failed to call webhook: Post \"https://kueue-webhook-service.redhat-ods-applications.svc:443/mutate-ray-io-v1-raycluster?timeout=10s\": no endpoints available for service \"kueue-webhook-service\""}]},"code":500}
```

**Diagnosis**

The Kueue pod might not be running.

**Resolution**

Contact your administrator to request assistance.

## My Ray cluster does not start {#_my_ray_cluster_does_not_start .section}

**Problem**

After you run the `cluster.apply()` command, when you run either the `cluster.details()` command or the `cluster.status()` command, the Ray Cluster remains in the `Starting` status instead of changing to the `Ready` status. No pods are created.

**Diagnosis**

1.  In the OpenShift console, select your project from the **Project** list.
2.  Check the workload resource:
    1.  Click **Search**, and from the **Resources** list, select **Workload**.
    2.  Select the workload resource that is created with the Ray cluster resource, and click the **YAML** tab.
    3.  Check the text in the `status.conditions.message` field, which provides the reason for remaining in the `Starting` state.
3.  Check the Ray cluster resource:
    1.  Click **Search**, and from the **Resources** list, select **RayCluster**.
    2.  Select the Ray cluster resource, and click the **YAML** tab.
    3.  Check the text in the `status.conditions.message` field.

**Resolution**

If you cannot resolve the problem, contact your administrator to request assistance.

## I see a "Default Local Queue not found" error message {#_i_see_a_default_local_queue_not_found_error_message .section}

**Problem**

After you run the `cluster.apply()` command, the following error is shown:

```bash
Default Local Queue with kueue.x-k8s.io/default-queue: true annotation not found please create a default Local Queue or provide the local_queue name in Cluster Configuration.
```

**Diagnosis**

No default local queue is defined, and a local queue is not specified in the cluster configuration.

**Resolution**

1.  In the OpenShift console, select your project from the **Project** list.
2.  Click **Search**, and from the **Resources** list, select **LocalQueue**.
3.  Resolve the problem in one of the following ways:
    -   If a local queue exists, add it to your cluster configuration as follows:

        ```bash
        local_queue="<local_queue_name>"
        ```

    -   If no local queue exists, contact your administrator to request assistance.

## I see a "local\_queue provided does not exist" error message {#_i_see_a_local_queue_provided_does_not_exist_error_message .section}

**Problem**

After you run the `cluster.apply()` command, the following error is shown:

```bash
local_queue provided does not exist or is not in this namespace. Please provide the correct local_queue name in Cluster Configuration.
```

**Diagnosis**

An incorrect value is specified for the local queue in the cluster configuration, or an incorrect default local queue is defined. The specified local queue either does not exist, or exists in a different namespace.

**Resolution**

1.  In the OpenShift console, select your project from the **Project** list.
2.  Click **Search**, and from the **Resources** list, select **LocalQueue**.
3.  Resolve the problem in one of the following ways:
    -   If a local queue exists, ensure that you spelled the local queue name correctly in your cluster configuration, and that the `namespace` value in the cluster configuration matches your project name. If you do not specify a `namespace` value in the cluster configuration, the Ray cluster is created in the current project.
    -   If no local queue exists, contact your administrator to request assistance.

## I cannot create a Ray cluster or submit jobs {#_i_cannot_create_a_ray_cluster_or_submit_jobs .section}

**Problem**

After you run the `cluster.apply()` command, an error similar to the following error is shown:

```bash
RuntimeError: Failed to get RayCluster CustomResourceDefinition: (403)
Reason: Forbidden
HTTP response body: {"kind":"Status","apiVersion":"v1","metadata":{},"status":"Failure","message":"rayclusters.ray.io is forbidden: User \"system:serviceaccount:regularuser-project:regularuser-workbench\" cannot list resource \"rayclusters\" in API group \"ray.io\" in the namespace \"regularuser-project\"","reason":"Forbidden","details":{"group":"ray.io","kind":"rayclusters"},"code":403}
```

**Diagnosis**

The correct OpenShift login credentials are not specified in the `TokenAuthentication` section of your notebook code.

**Resolution**

1.  Identify the correct OpenShift login credentials as follows:
    1.  In the OpenShift console header, click your username and click **Copy login command**.
    2.  In the new tab that opens, log in as the user whose credentials you want to use.
    3.  Click **Display Token**.
    4.  From the **Log in with this token** section, copy the `token` and `server` values.
2.  In your notebook code, specify the copied `token` and `server` values as follows:

    ```bash
    auth = TokenAuthentication(
        token = "<token>",
        server = "<server>",
        skip_tls=False
    )
    auth.login()
    ```


## My pod provisioned by Kueue is terminated before my image is pulled {#_my_pod_provisioned_by_kueue_is_terminated_before_my_image_is_pulled .section}

**Problem**

Kueue waits for a period of time before marking a workload as ready for all of the workload pods to become provisioned and running. By default, Kueue waits for 5 minutes. If the pod image is very large and is still being pulled after the 5-minute waiting period elapses, Kueue fails the workload and terminates the related pods.

**Diagnosis**

1.  In the OpenShift console, select your project from the **Project** list.
2.  Click **Search**, and from the **Resources** list, select **Pod**.
3.  Click the Ray head pod name to open the pod details page.
4.  Click the **Events** tab, and review the pod events to check whether the image pull completed successfully.

**Resolution**

If the pod takes more than 5 minutes to pull the image, contact your administrator to request assistance.

## Additional resources

-   [Troubleshooting common problems with distributed workloads for administrators](../administer/troubleshooting-common-problems-with-distributed-workloads-for-administrators.md)
-   [Troubleshooting common problems with Kueue](../administer/troubleshooting-common-problems-with-kueue.md)
