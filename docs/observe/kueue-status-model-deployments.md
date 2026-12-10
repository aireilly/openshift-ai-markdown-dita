---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Model deployment scheduling status {#kueue-status-model-deployments}

Learn how scheduling states appear for supported model deployments and why a deployment might wait for resources, quota, or admission.

When Kueue workload scheduling is active for a namespace, the **Status** column of the Model Deployments Overview page shows Kueue-specific pre-admission states in addition to the standard KServe lifecycle status. These states help you understand why a deployment is waiting for resources, quota, or admission before the model serving runtime starts.

Kueue scheduling status is visible only when both of the following conditions are true:

-   Kueue is enabled in the Data Science Cluster \(DSC\) configuration, verified by the dashboard via the `/api/dsc/status` endpoint.
-   The project namespace has the label `kueue.openshift.io/managed: "true"`.

If either condition is absent, the Status column displays the standard model serving status and no Kueue indicators appear. The dashboard checks both conditions independently so that deployments in unmanaged namespaces are not affected.

Kueue scheduling status is supported for the following deployment types:

-   `InferenceService` \(v1beta1\) with a single predictor `Deployment`.
-   Single-node `LLMInferenceService` \(v1alpha2\) without a `spec.worker` or `spec.prefill` configuration.

Multi-node and disaggregated `LLMInferenceService` topologies, training workloads, and workbenches are not in scope for this feature.

When Kueue is active for a deployment, the dashboard tracks the associated Workload CR for each pod. Before Kueue admits the workload, the Status column can show one of the following pre-admission states: Queued, Quota Pending, Admission check, Preempted, Blocked on preemption, Evicted, Requeued, Inadmissible, or Failed. A newly created Workload CR that has no `status.conditions` yet displays as **Queued** by default. After Kueue admits the workload, the Status column returns to the normal KServe lifecycle status; the Admitted state itself is not shown as a separate Kueue badge.

For deployments with multiple replicas, each pod has its own Workload CR. The dashboard displays the most restrictive non-admitted scheduling state across all pods, so that a delayed replica is not hidden by replicas that have already been admitted.

The dashboard correlates Workload CRs back to an InferenceService using the following chain: the Workload CR's `ownerReference` points to the Pod, and the Pod carries a `serving.kserve.io/inferenceservice` label that identifies the InferenceService. Kueue manages scheduling at the Pod level \(one Workload CR per Pod\) using the Plain Pod integration pattern, so a multi-replica deployment produces multiple Workload CRs. During scale-up, some Pods may be admitted while others are still pending; the dashboard shows the most restrictive state to reflect that the deployment is not fully scheduled.

Scheduling data is retrieved through the dashboard's `/api/k8s/*` pass-through endpoint using the authenticated user's own token, not a service account. Users who have read access to Workload CRs in the namespace see Kueue scheduling status. Users whose access is denied \(HTTP 403\) see the standard KServe-derived status instead. No elevated permissions or service account escalation is involved; visibility differences between users reflect their individual RBAC access.

Status information updates within approximately 5 seconds of a Workload CR condition change, without requiring a page refresh. When the dashboard cannot retrieve Workload CR data — for example, because of an RBAC denial \(403\), a watch reset, a 410 Gone response, or a WebSocket error — it omits Kueue-specific information silently. No error message or empty Kueue status column is displayed; the standard model serving status continues to appear.

<related-links>
&#10;    <link href="kueue-workload-resource-details.md" format="markdown"/>&#10;  
</related-links>
