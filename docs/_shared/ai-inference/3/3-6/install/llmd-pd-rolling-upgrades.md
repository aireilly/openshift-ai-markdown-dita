---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Prefill-decode rolling upgrades {#llmd-pd-rolling-upgrades}

A rolling upgrade of a disaggregated prefill-decode `LLMInferenceService` deployment replaces the prefill and decode pods in place, so pods from the old and the new revision serve traffic together until the rollout completes.

The `spec.rolloutStrategy` and `spec.prefill.rolloutStrategy` fields set the pace of the rollout for each role.

## Incompatible revisions during an upgrade {#incompatible-revisions-during-an-upgrade .section}

Some configuration changes, such as the vLLM version, the model, or the KV cache transfer configuration, produce pods that cannot exchange the KV cache with the pods of the previous revision. If the router pairs a prefill pod and a decode pod from incompatible revisions, the request fails.

Prefill and decode are separate workloads that roll out at their own pace, so both revisions can have ready pods for as long as the rollout runs.

## Preventing KV cache transfers across incompatible pods {#preventing-kv-cache-transfers-across-incompatible-pods .section}

The `LLMInferenceService` controller computes one revision from the rendered prefill and decode pod templates, and stamps every prefill and decode pod with the shared `serving.kserve.io/llmisvc-revision` label. A change to either pod template creates a new revision for both roles. Changes to `replicas` and `rolloutStrategy` do not, so scaling a role does not split traffic.

The controller sets the label only on services whose pod templates already declare `serving.kserve.io/llmisvc-revision`. Labelling is therefore opt-in, and upgrading to this release neither modifies the pod templates of running services nor rolls out every existing deployment. The prefill-decode presets in `LLMInferenceServiceConfig` declare the label, so new deployments are labelled by default. To add it to an existing service, declare the label with an empty value in the prefill and decode pod templates, and the controller fills in the revision.

The `disaggregatedset-rollout-screener` plugin in the endpoint picker \(EPP\) reads the revision label and the role label from the pods, and restricts each request to a prefill pod and a decode pod that share a revision.

## Additional resources

-   [Configure revision-aware routing for prefill-decode rolling upgrades](llmd-configuring-pd-revision-aware-routing.md)
