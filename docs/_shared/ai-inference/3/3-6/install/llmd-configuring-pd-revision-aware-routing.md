---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Configure revision-aware routing for prefill-decode rolling upgrades {#llmd-configuring-pd-revision-aware-routing}

You can add the `disaggregatedset-rollout-screener` plugin to the endpoint picker \(EPP\) configuration of a prefill-decode `LLMInferenceService` so that each request uses a prefill pod and a decode pod from the same revision.

## Prerequisites

-   You have deployed a disaggregated prefill-decode `LLMInferenceService` by using the prefill-decode presets from this release.
-   You have installed the Kubernetes CLI \(`kubectl`\). On OpenShift Container Platform, you can use the OpenShift CLI \(`oc`\) instead.
-   You have permissions to edit `LLMInferenceService` resources in the namespace.

## About this task

The default prefill-decode EPP configuration does not include the screener plugin, so you must supply a complete EPP configuration in `spec.router.scheduler.config.inline`. The `plugins` list in your configuration replaces the default list, so the example in this procedure repeats the default prefill-decode plugins and adds the screener to them.

The screener runs once for each request, before the scheduling profiles. It drops any revision that has no ready pod for one of the required roles, and then selects one revision by weight. The `max-role` mode weights each revision by its ready pod count for the role with the most ready pods across all revisions. The `sum` mode weights each revision by the total of its ready prefill and decode pods. Use `max-role` for a stable, asymmetric role ratio, such as 2 prefill pods and 10 decode pods. Use `sum` when the ratio between the roles changes because of scaling or a topology change.

The plugin is an experimental plugin in the llm-d router, so the EPP must run with the `--allow-experimental-plugins` argument. The prefill-decode presets in this release set this argument.

## Procedure

1.  Add the following `spec.router.scheduler.config.inline` section to your `LLMInferenceService` CR, for example:

    ```yaml
    apiVersion: serving.kserve.io/v1alpha2
    kind: LLMInferenceService
    metadata:
      name: <llmisvc_name>
      namespace: <namespace>
    spec:
      router:
        scheduler:
          config:
            inline:
              apiVersion: llm-d.ai/v1
              kind: EndpointPickerConfig
              plugins:
                - type: disaggregatedset-rollout-screener
                  name: llmisvc-rollout-screener
                  parameters:
                    scope:
                      labelSelector: "app.kubernetes.io/name={{ .ObjectMeta.Name }},app.kubernetes.io/part-of=llminferenceservice,kserve.io/component=workload"
                    revisionGating:
                      revisionLabelKey: serving.kserve.io/llmisvc-revision
                      roleLabelKey: llm-d.ai/role
                      mode: max-role
                      requiredRoles:
                        - prefill
                        - decode
                - type: always-disagg-pd-decider
                - type: disagg-profile-handler
                  parameters:
                    deciders:
                      prefill: always-disagg-pd-decider
                - type: prefill-filter
                - type: decode-filter
                - type: approx-prefix-cache-producer
                - type: inflight-load-producer
                - type: prefix-cache-affinity-filter
                - type: token-load-scorer
                - type: active-request-scorer
                - type: max-score-picker
              schedulingProfiles:
                - name: prefill
                  plugins:
                    - pluginRef: prefill-filter
                    - pluginRef: prefix-cache-affinity-filter
                    - pluginRef: token-load-scorer
                    - pluginRef: max-score-picker
                - name: decode
                  plugins:
                    - pluginRef: decode-filter
                    - pluginRef: active-request-scorer
                    - pluginRef: max-score-picker
    # ...
    ```

    where:

    `scope.labelSelector`
    :   selects the workload pods of this service. The controller replaces `{{ .ObjectMeta.Name }}` with the service name. If the namespace contains only one `LLMInferenceService`, you can use `kserve.io/component=workload` instead.

    `revisionGating.mode`
    :   is `max-role` or `sum`. The `disabled` mode turns off revision selection.

    `revisionGating.requiredRoles`
    :   is a list of the roles that a revision must have ready pods for before it receives traffic. In `max-role` mode, the order of the list breaks a tie between roles with equal ready pod counts.

    Do not add the screener to a scheduling profile. The EPP discovers it from the top-level `plugins` list.

2.  Apply the CR changes. The scheduler pod restarts with the new EPP configuration.


## Verification

1.  Check that the prefill and decode pods carry the same revision label by running the following command:

    ```bash
    $ kubectl get pods -n <namespace> -l app.kubernetes.io/name=<llmisvc_name> -L serving.kserve.io/llmisvc-revision,llm-d.ai/role
    ```

2.  Check that the EPP reports the revision share by querying the following metric from the scheduler pod metrics endpoint:

    ```text
    llm_d_epp_disaggregatedset_revision_gating_share
    ```

    With one revision running, the metric reports a share of `1` for that revision.
