---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# EvalHub Kueue integration overview {#evalhub-kueue-integration-overview}

When the installed Red Hat build of Kueue Operator, EvalHub can routes evaluation jobs through Kueue’s workload queuing and quota management system.

!!! important
    EvalHub Kueue integration is a Technology Preview feature only. Technology Preview features are not supported with Red Hat production service level agreements \(SLAs\) and might not be functionally complete. Red Hat does not recommend using them in production. These features provide early access to upcoming product features, enabling customers to test functionality and provide feedback during the development process.

## How EvalHub integrates with Kueue {#_how_evalhub_integrates_with_kueue .section}

When you submit an evaluation job and specify a Kueue LocalQueue name, EvalHub sets the `kueue.x-k8s.io/queue-name` label on the Kubernetes Job resource. The Kueue Operator watches for this label and routes the Job through the specified queue for admission control and scheduling.

The TrustyAI Operator detects whether the Kueue Workload API \(`kueue.x-k8s.io/v1beta1`\) is available on your cluster at startup. If Kueue is not installed, the Kueue workload monitoring components are disabled, and EvalHub uses the default Kubernetes scheduler.

## EvalHub behavior scenarios with configured Kueue {#_evalhub_behavior_scenarios_with_configured_kueue .section}

**Kueue present, valid queue**
:   When you specify a LocalQueue that exists and is backed by an active ClusterQueue, EvalHub submits the Job through that queue. The job transitions to a `pending` state while waiting for Kueue to admit it. Once Kueue reserves quota, the job progresses to `running`. This ensures your evaluation workload respects the quota and fair-sharing policies defined in the ClusterQueue.

**Kueue present, invalid queue**
:   If you specify a LocalQueue that does not exist in the namespace, or if the backing ClusterQueue is stopped or unavailable, the job transitions to `failed` with a `queue_error` message code. Check the queue configuration and namespace labels in *Configure Kueue for evaluation jobs*.

**Kueue absent**
:   If the Kueue Operator is not installed or the Workload API is not available, the `kueue.x-k8s.io/queue-name` label is ignored by the default Kubernetes scheduler. The evaluation job runs immediately with default scheduling, and no error occurs. This allows clusters to transition to Kueue management without requiring changes to job submission logic.

## Namespace labels for Kueue integration {#_namespace_labels_for_kueue_integration .section}

To use Kueue with EvalHub, both of the following labels must be present on the tenant namespace:

`evalhub.trustyai.opendatahub.io/tenant=`
:   This label registers the namespace as an EvalHub tenant. The TrustyAI Operator watches for this label and provisions the necessary roles and service accounts.

`kueue.openshift.io/managed=true`
:   This label marks the namespace as managed by Kueue. The Kueue Operator watches for this label and enables workload admission control in the namespace.

Both labels are required for Kueue integration to function.

## Additional resources

-   [Configure your cluster for Kueue integration](#evalhub-configure-kueue-for-evaluation-jobs)
-   [Submit evaluation jobs with Kueue](#evalhub-submit-an-evaluation-job)
-   [Red Hat build of Kueue on OpenShift](https://docs.redhat.com/en/documentation/openshift_container_platform/latest/html/ai_workloads/red-hat-build-of-kueue)
-   [Manage workloads at scale](../administer/managing-workloads-with-kueue.md)
