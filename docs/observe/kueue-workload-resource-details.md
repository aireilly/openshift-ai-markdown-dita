---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Model deployment scheduling states {#kueue-workload-resource-details}

Interpret scheduling states, resource details, and queue information to determine why a model deployment is waiting and what action to take.

## Scheduling states {#kueue-scheduling-states .section}

The following table describes each Kueue scheduling state that can appear in the **Status** column of the Model Deployments Overview page. A newly created Workload CR with no `status.conditions` yet displays as **Queued**. **Queued** and **Quota Pending** are distinct states: Queued reflects a workload with no conditions, while Quota Pending reflects a workload where quota is available but admission is not yet granted. The **Admitted** state is not shown as a Kueue badge; after admission the Status column returns to the normal KServe lifecycle status.

| State | Meaning | What to do |
|---|---|---|
| Queued | The Workload CR exists but has no `status.conditions` yet. This is the initial state immediately after the workload is created. | Wait while Kueue processes the workload and assigns it to a queue. |
| Quota Pending | Quota is available but admission has not yet been granted. This state corresponds to the Workload CR having a `QuotaReserved` condition that is False with reason `Pending`, or an `Admitted` condition that is False while `QuotaReserved` is True. | Wait while Kueue completes the admission process. Contact an administrator if the workload remains in this state for an extended period. |
| Admission check | The deployment is undergoing admission checks before Kueue can schedule it. This corresponds to the Workload CR having a `QuotaReserved` condition but pending admission check conditions. | Wait for the admission checks to complete. Contact an administrator if the check does not progress. |
| Preempted | The workload lost its reservation because its resources were assigned to a higher-priority workload. This corresponds to the Workload CR having an `Evicted` condition with reason `Preempted`. | Wait for the workload to be re-queued and scheduled again. Review resource availability with an administrator if preemption is frequent. |
| Blocked on preemption | The deployment is waiting for other workloads to be preempted so that its resources become available. | Wait for preemption to complete. Review cluster scheduling policies with an administrator if the wait is extended. |
| Evicted | The workload was removed from scheduling. This corresponds to the Workload CR having an `Evicted` condition that is not due to preemption. | Review the deployment and cluster scheduling conditions before retrying. Contact an administrator if the cause is unclear. |
| Requeued | The workload was returned to a queue after a scheduling event, such as eviction or preemption. This corresponds to the Workload CR having a `Requeued` condition set to true. | Wait for the workload to be scheduled again. |
| Inadmissible | The deployment cannot be admitted because it references an unconfigured, missing, or unavailable LocalQueue. This corresponds to the Workload CR having a `QuotaReserved` condition with reason `Inadmissible`. | Verify that the LocalQueue exists and is configured correctly. Contact an administrator if the LocalQueue is missing or unavailable. |
| Failed | The workload failed during scheduling or admission. This corresponds to the Workload CR having an `Admitted` condition set to false with a failure reason. | Review the deployment configuration and Kueue conditions. Contact an administrator for assistance. |

## Workload CR condition-to-state mapping {#kueue-condition-mapping .section}

The dashboard derives the displayed scheduling state from the conditions in the Workload CR `status.conditions` field. The following table shows the mapping.

| Condition | Value / Reason | Displayed state |
|---|---|---|
| No conditions present | — | Queued |
| `QuotaReserved` | False, reason: `Pending` | Quota Pending |
| `QuotaReserved` | False, reason: `Inadmissible` | Inadmissible |
| `Admitted` False while `QuotaReserved` True | False \(Admitted\), True \(QuotaReserved\) | Quota Pending |
| `QuotaReserved` | True, admission checks pending | Admission check |
| `Admitted` | True | Normal KServe status \(no Kueue badge\) |
| `Admitted` | False, with failure reason | Failed |
| `Evicted` | True, reason: `Preempted` | Preempted |
| `Evicted` | True, other reason | Evicted |
| `Requeued` | True | Requeued |

## Multi-replica state aggregation {#kueue-multi-replica .section}

Kueue creates a Workload CR for each pod in a deployment. When a deployment has multiple replicas, the dashboard displays the most restrictive non-admitted state across all Workload CRs. If any pod is in a non-admitted state \(such as Queued or Preempted\), that state appears in the Status column even if other pods have been admitted. This prevents a delayed replica from being hidden by replicas that have already been admitted.

## Resource tooltip fields {#kueue-resource-tooltip .section}

Hover over a Kueue status badge to view the resource tooltip. The tooltip shows values from the Workload CR `spec.podSets` \(requested\) and `status.admission` \(admitted\) fields.

| Field | Source in Workload CR | Description |
|---|---|---|
| Requested CPU | `spec.podSets[*].template.spec.containers[*].resources.requests.cpu` | Total CPU requested by the pod set before admission. |
| Admitted CPU | `status.admission.podSetAssignments[*].resourceUsage.cpu` | CPU allocated by Kueue at admission time. |
| Requested memory | `spec.podSets[*].template.spec.containers[*].resources.requests.memory` | Total memory requested by the pod set before admission. |
| Admitted memory | `status.admission.podSetAssignments[*].resourceUsage.memory` | Memory allocated by Kueue at admission time. |
| Requested GPU | `spec.podSets[*].template.spec.containers[*].resources.requests` \(GPU resource key\) | Total GPU requested by the pod set before admission. |
| Admitted GPU | `status.admission.podSetAssignments[*].resourceUsage` \(GPU resource key\) | GPU allocated by Kueue at admission time. |

## Queue position fields {#kueue-queue-position .section}

When the dashboard can retrieve queue position data from the Kueue Visibility API \(`PendingWorkloadsSummary`\), the following fields are shown in the status details.

| Field | Description |
|---|---|
| `positionInLocalQueue` | The workload's position within its assigned LocalQueue. A lower number means the workload is closer to admission within the local queue. |
| `positionInClusterQueue` | The workload's position within the ClusterQueue. A lower number means the workload is closer to admission across the entire cluster queue. |

Queue position is not displayed if RBAC access to the LocalQueue subresource is denied \(HTTP 403\). The page continues to display other scheduling information without showing an error.

## Fallback behavior {#kueue-fallback-behavior .section}

The dashboard degrades gracefully when Workload CR data is unavailable. In the following situations, Kueue-specific information is omitted silently and the standard model serving status continues to appear:

-   RBAC denies read access to the Workload CR \(HTTP 403\).
-   The Workload CR no longer exists \(HTTP 410 Gone\).
-   The watch connection is reset or a WebSocket error occurs.
-   The Kueue CRD is uninstalled after the page loads.

No error message or empty Kueue status column is displayed in these cases.
