---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Promote or roll back a controlled deployment {#promoting-or-rolling-back-a-controlled-deployment}

After you deploy a canary version and compare per-version inference metrics, you can promote the canary to full traffic or roll back to the previous version. You can also force-stop a version to reclaim GPU resources, and delete old versions after successful promotion.

## Prerequisites

-   You have deployed a canary version as described in [Deploy a canary version of an inference workload](#deploying-a-canary-inference-workload).
-   The `GroupReady` condition is `True` on both versions.
-   You have access to the OpenShift CLI \(`oc`\).

## Procedure

1.  To promote the canary version, set the production version weight to 0 so that all traffic goes to the canary:

    ```terminal
    $ oc patch llminferenceservice <production-llmisvc-name> -n <namespace> \
        --type merge -p '{"spec":{"router":{"route":{"weight":0}}}}'
    ```

    The production version pods remain active but idle. Because the production version still exists in the routing group at weight 0, you can roll back by restoring its weight.

2.  To roll back during a controlled deployment, restore the original version weight and set the canary version weight to 0:

    ```terminal
    $ oc patch llminferenceservice <production-llmisvc-name> -n <namespace> \
        --type merge -p '{"spec":{"router":{"route":{"weight":9}}}}'
    $ oc patch llminferenceservice <canary-llmisvc-name> -n <namespace> \
        --type merge -p '{"spec":{"router":{"route":{"weight":0}}}}'
    ```

    !!! note
        Rollback options depend on the state of the original version:

        -   If the original version still exists with weight 0, adjust weights back to restore traffic.
        -   If the original version was stopped with the `serving.kserve.io/stop` annotation, remove the annotation and restore the weight.
        -   If the original version was deleted, you must redeploy it from the original manifest.

3.  Optional: To reclaim GPU resources from a version that is no longer receiving traffic, force-stop it by applying the `serving.kserve.io/stop` annotation:

    ```terminal
    $ oc annotate llminferenceservice <llmisvc-name> -n <namespace> \
        serving.kserve.io/stop=true
    ```

    A stopped member remains in the routing group but is omitted from `backendRef` entries in peer members' `HTTPRoutes`, regardless of the `spec.router.route.weight` value. The member `stopped` field in `status.router.group.members` is set to `true`.

    To resume a stopped version, remove the annotation:

    ```terminal
    $ oc annotate llminferenceservice <llmisvc-name> -n <namespace> \
        serving.kserve.io/stop-
    ```

4.  To delete an old version after successful promotion, delete the `LLMInferenceService` resource:

    ```terminal
    $ oc delete llminferenceservice <old-llmisvc-name> -n <namespace>
    ```

    !!! warning
        Do not delete a version that has a weight greater than 0. Deleting a member with active traffic causes `500` errors for in-flight requests until the remaining group members reconcile. Always set the weight to 0 and verify that the `GroupReady` condition reflects the updated group membership before deleting.

    The control plane holds the deletion until peer members remove the corresponding `backendRef` from their `HTTPRoutes`, so in-flight requests to other members are not disrupted.


## Verification

-   After promotion or rollback, verify the routing group state:

    ```terminal
    $ oc get llminferenceservice -n <namespace> \
        -o custom-columns='NAME:.metadata.name,GROUP:.status.router.group.name,WEIGHT:.spec.router.route.weight,READY:.status.conditions[?(@.type=="GroupReady")].status'
    ```

-   After force-stopping a version, verify that the member shows as stopped by querying a peer member that is still running in the same routing group:

    ```terminal
    $ oc get llminferenceservice <peer-llmisvc-name> -n <namespace> \
        -o jsonpath='{.status.router.group.members}' | jq '.'
    ```

    The peer’s `status.router.group.members` lists the stopped member with `"stopped": true`. The `weight` field reports the member’s declared `spec.router.route.weight` value.

    !!! note
        Query a peer member, not the stopped service itself. The stopped service’s own `status.router` is cleared when the stop annotation is applied.


The following table summarizes each lifecycle operation, its precondition, and expected outcome.

**Controlled deployment lifecycle operations**

<table>
<thead>
<tr><th>Operation</th><th>Command</th><th>Precondition</th><th>Expected outcome</th></tr>
</thead>
<tbody>
<tr><td><p>Promote canary</p></td><td><p><code>oc patch</code> old version weight to 0</p></td><td><p>Both versions at <code>GroupReady=True</code></p></td><td><p>All traffic goes to canary. Old version pods remain active but idle.</p></td></tr>
<tr><td><p>Roll back</p></td><td><p><code>oc patch</code> canary weight to 0, restore old version weight</p></td><td><p>Old version still exists in group</p></td><td><p>All traffic returns to old version. Canary pods remain active but idle.</p></td></tr>
<tr><td><p>Force-stop</p></td><td><p><code>oc annotate</code> with <code>serving.kserve.io/stop=true</code></p></td><td><p>Version weight is 0</p></td><td><p>GPU resources are reclaimed. Member remains in group with <code>stopped=true</code> and is omitted from <code>backendRef</code> entries.</p></td></tr>
<tr><td><p>Delete</p></td><td><p><code>oc delete llminferenceservice</code></p></td><td><p>Version weight is 0 and <code>GroupReady=True</code></p></td><td><p>Resource removed. Control plane holds deletion until peers reconcile.</p></td></tr>
</tbody>
</table>
