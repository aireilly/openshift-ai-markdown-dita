---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Kueue-specific job status behavior {#evalhub-kueue-specific-job-status-behavior}

When an evaluation job is submitted with a Kueue queue, the job status transitions behave differently from jobs without Kueue.

The `pending` state indicates that the job is waiting for Kueue to admit the workload. The job remains in `pending` until sufficient quota is available in the specified LocalQueue. Once Kueue reserves quota, the job transitions to `running`.

If a job fails with a `queue_error` message code, the specified Kueue queue could not be resolved. This typically means the LocalQueue does not exist in the namespace, or the backing ClusterQueue is stopped or unavailable. Check the queue configuration and namespace labels as described in *Configure Kueue for evaluation jobs*.

When Kueue preempts or evicts a job to make room for higher-priority work, the job status in the EvalHub API remains `running`. To detect preemption, check the Kubernetes `Workload` resource conditions.

## Additional resources

-   [Configure Kueue for evaluation jobs](#evalhub-configure-kueue-for-evaluation-jobs)
-   [Understanding preemption in evaluation jobs](https://developers.redhat.com/articles/2026/06/18/manage-llm-evaluation-workloads-scale-evalhub-and-kueue#understanding_preemption_in_evaluation_jobs)
