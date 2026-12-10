---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Troubleshooting reference: Kueue {#troubleshooting-common-problems-with-Kueue}

If your users are experiencing errors in Red Hat OpenShift AI relating to Kueue workloads, read this section to understand what could be causing the problem, and how to resolve the problem.

If the problem is not documented here or in the release notes, contact Red Hat Support.

## A user receives a "failed to call webhook" error message for Kueue {#_a_user_receives_a_failed_to_call_webhook_error_message_for_kueue .section}

**Problem**

After the user runs the `cluster.apply()` command, the following error is shown:

```bash
ApiException: (500)
Reason: Internal Server Error
HTTP response body: {"kind":"Status","apiVersion":"v1","metadata":{},"status":"Failure","message":"Internal error occurred: failed calling webhook \"mraycluster.kb.io\": failed to call webhook: Post \"https://kueue-webhook-service.redhat-ods-applications.svc:443/mutate-ray-io-v1-raycluster?timeout=10s\": no endpoints available for service \"kueue-webhook-service\"","reason":"InternalError","details":{"causes":[{"message":"failed calling webhook \"mraycluster.kb.io\": failed to call webhook: Post \"https://kueue-webhook-service.redhat-ods-applications.svc:443/mutate-ray-io-v1-raycluster?timeout=10s\": no endpoints available for service \"kueue-webhook-service\""}]},"code":500}
```

**Diagnosis**

The Kueue pod might not be running.

**Resolution**

1.  In the OpenShift console, select the user’s project from the **Project** list.
2.  Click **Workloads → Pods**.
3.  Verify that the Kueue pod is running. If necessary, restart the Kueue pod.
4.  Review the logs for the Kueue pod to verify that the webhook server is serving, as shown in the following example:

    ```bash
    {"level":"info","ts":"2024-06-24T14:36:24.255137871Z","logger":"controller-runtime.webhook","caller":"webhook/server.go:242","msg":"Serving webhook server","host":"","port":9443}
    ```


## A user receives a "Default Local Queue … not found" error message {#_a_user_receives_a_default_local_queue_not_found_error_message .section}

**Problem**

After the user runs the `cluster.apply()` command, the following error is shown:

```bash
Default Local Queue with kueue.x-k8s.io/default-queue: true annotation not found please create a default Local Queue or provide the local_queue name in Cluster Configuration.
```

**Diagnosis**

No default local queue is defined, and a local queue is not specified in the cluster configuration.

**Resolution**

1.  Check whether a local queue exists in the user’s project, as follows:
    1.  In the OpenShift console, select the user’s project from the **Project** list.
    2.  Click **Home → Search**, and from the **Resources** list, select **LocalQueue**.
    3.  If no local queues are found, create a local queue.
    4.  Provide the user with the details of the local queues in their project, and advise them to add a local queue to their cluster configuration.
2.  Define a default local queue.

    For information about creating a local queue and defining a default local queue, see [Configuring quota management for distributed workloads](configuring-quota-management-for-distributed-workloads.md).


## A user receives a "local\_queue provided does not exist" error message {#_a_user_receives_a_local_queue_provided_does_not_exist_error_message .section}

**Problem**

After the user runs the `cluster.apply()` command, the following error is shown:

```bash
local_queue provided does not exist or is not in this namespace. Please provide the correct local_queue name in Cluster Configuration.
```

**Diagnosis**

An incorrect value is specified for the local queue in the cluster configuration, or an incorrect default local queue is defined. The specified local queue either does not exist, or exists in a different namespace.

**Resolution**

1.  In the OpenShift console, select the user’s project from the **Project** list.
2.  Click **Search**, and from the **Resources** list, select **LocalQueue**.
3.  Resolve the problem in one of the following ways:
    -   If no local queues are found, create a local queue.
    -   If one or more local queues are found, provide the user with the details of the local queues in their project. Advise the user to ensure that they spelled the local queue name correctly in their cluster configuration, and that the `namespace` value in the cluster configuration matches their project name.
4.  Define a default local queue.

    For information about creating a local queue and defining a default local queue, see [Configuring quota management for distributed workloads](configuring-quota-management-for-distributed-workloads.md).


## The pod provisioned by Kueue is terminated before the image is pulled {#_the_pod_provisioned_by_kueue_is_terminated_before_the_image_is_pulled .section}

**Problem**

Kueue waits for a period of time before marking a workload as ready for all of the workload pods to become provisioned and running. By default, Kueue waits for 5 minutes. If the pod image is very large and is still being pulled after the 5-minute waiting period elapses, Kueue fails the workload and terminates the related pods.

**Diagnosis**

1.  In the OpenShift console, select the user’s project from the **Project** list.
2.  Click **Workloads** → **Pods**.
3.  Click the user’s pod name to open the pod details page.
4.  Click the **Events** tab, and review the pod events to check whether the image pull completed successfully.

**Resolution**

If the pod takes more than 5 minutes to pull the image, resolve the problem in one of the following ways:

-   Add an `OnFailure` restart policy for resources that are managed by Kueue.
-   Configure a custom timeout for the `waitForPodsReady` property in the `Kueue` custom resource \(CR\). The CR is installed in the `openshift-kueue-operator` namespace by the Red Hat build of Kueue Operator.

For more information about this configuration option, see [Enabling waitForPodsReady](https://kueue.sigs.k8s.io/docs/tasks/manage/setup_wait_for_pods_ready/#enabling-waitforpodsready) in the Kueue documentation.

## Additional resources

-   [Troubleshooting common problems with distributed workloads for administrators](troubleshooting-common-problems-with-distributed-workloads-for-administrators.md)
-   [Troubleshooting distributed workloads for users](../develop/troubleshooting-common-problems-with-distributed-workloads-for-users.md)
