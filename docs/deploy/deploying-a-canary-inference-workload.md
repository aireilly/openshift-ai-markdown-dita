---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Deploy a canary version of an inference workload {#deploying-a-canary-inference-workload}

You can deploy a canary version of an inference workload alongside an existing production version to test changes on a fraction of live traffic. By assigning both versions to the same routing group and configuring their weights, you control how much traffic each version receives.

## Prerequisites

-   You have a production `LLMInferenceService` deployed and serving traffic.
-   Your `LLMInferenceService` uses Gateway API mode with controller-managed routes. Ingress mode and custom `HTTPRoute` refs, also known as bring-your-own \(BYO\) routes, are not supported with traffic splitting.
-   You have sufficient compute resources, such as GPUs, to run two versions of the inference workload simultaneously.
-   Prometheus metrics collection is enabled for your Distributed Inference with llm-d deployment.
-   You have access to the OpenShift CLI \(`oc`\).

## Procedure

1.  Add the `group` and `weight` fields to your existing production `LLMInferenceService` if they are not already set.

    Open your production `LLMInferenceService` manifest and add `spec.router.route.group` and `spec.router.route.weight`:

    ```yaml
    apiVersion: serving.kserve.io/v1alpha2
    kind: LLMInferenceService
    metadata:
      name: <production-llmisvc-name>
      namespace: <namespace>
    spec:
      model:
        name: <model-name>
        uri: <model-uri>
      router:
        route:
          group: <group-name>
          weight: 9
        gateway: {}
        scheduler: {}
      # ...existing spec fields...
    ```

    where:

    `<production-llmisvc-name>`
    :   Specifies the name of your existing production `LLMInferenceService`.

    `<namespace>`
    :   Specifies the namespace where the production deployment runs.

    `<model-name>`
    :   Specifies the model name.

    `<model-uri>`
    :   Specifies the URI from where the model is downloaded.

    `<group-name>`
    :   Specifies the routing group name. Use 1 to 63 lowercase alphanumeric characters or hyphens, matching the pattern `^[a-z0-9]([a-z0-9-]*[a-z0-9])?$`.

    Apply the updated manifest:

    ```terminal
    $ oc apply -f <production-llmisvc-file>.yaml
    ```

2.  Create a manifest for the canary `LLMInferenceService` with the same routing group name as the production version, starting at weight 1:

    ```yaml
    apiVersion: serving.kserve.io/v1alpha2
    kind: LLMInferenceService
    metadata:
      name: <canary-llmisvc-name>
      namespace: <namespace>
    spec:
      model:
        name: <model-name>
        uri: <canary-model-uri>
      replicas: <replica-count>
      router:
        route:
          group: <group-name>
          weight: 1
        gateway: {}
        scheduler: {}
      template:
        containers:
        - name: main
          resources:
            limits:
              nvidia.com/gpu: "<gpu-count>"
            # ...resource configuration...
    ```

    where:

    `<canary-llmisvc-name>`
    :   Specifies a name for the canary version that is distinct from the production version name.

    `<canary-model-uri>`
    :   Specifies the model URI for the canary version, such as a new model revision or engine build.

    `<group-name>`
    :   Specifies the same routing group name used by the production version.

    `<model-name>`
    :   Specifies the model name for the canary version. In a typical canary deployment, use the same model name as the production version.

    !!! important
        Start the canary weight at a small nonzero value such as 1 rather than 0. Deploying at weight 0 and then increasing the weight later can cause transient connection failures while the backend warms up. A small nonzero weight ensures the backend cluster is warmed immediately with minimal traffic. With a production weight of 9 and a canary weight of 1, approximately 10% of traffic goes to the canary version.

3.  Apply the canary manifest:

    ```terminal
    $ oc apply -f <canary-llmisvc-file>.yaml
    ```

4.  Wait for the `GroupReady` condition to become `True`:

    ```terminal
    $ oc wait llminferenceservice <canary-llmisvc-name> -n <namespace> \
        --for=condition=GroupReady --timeout=300s
    ```

5.  Verify the routing group membership by listing all `LLMInferenceService` resources in the namespace:

    ```terminal
    $ oc get llminferenceservice -n <namespace> \
        -o custom-columns='NAME:.metadata.name,GROUP:.status.router.group.name,WEIGHT:.spec.router.route.weight,READY:.status.conditions[?(@.type=="GroupReady")].status'
    ```

    The output lists all group members with their configured weights and `GroupReady` status:

    ```
    NAME                            GROUP            WEIGHT   READY
    _<production-llmisvc-name>_     _<group-name>_   9        True
    _<canary-llmisvc-name>_         _<group-name>_   1        True
    ```

    Verify that both versions belong to the same routing group and that `GroupReady` is `True` on both.

6.  Adjust the traffic split to shift more traffic to the canary by updating the weight fields on both versions.

    For example, to shift to a 50/50 split:

    ```terminal
    $ oc patch llminferenceservice <production-llmisvc-name> -n <namespace> \
        --type merge -p '{"spec":{"router":{"route":{"weight":5}}}}'
    $ oc patch llminferenceservice <canary-llmisvc-name> -n <namespace> \
        --type merge -p '{"spec":{"router":{"route":{"weight":5}}}}'
    ```


## Verification

-   Verify that the canary version is serving inference requests:

    ```terminal
    $ curl -s -H "Authorization: Bearer <token>" \
        "$(oc get llminferenceservice <canary-llmisvc-name> -n <namespace> \
        -o jsonpath='{.status.url}')/v1/models"
    ```

    A successful response confirms that the canary version is ready to handle traffic.


!!! note
    All members of a routing group must have matching `security.opendatahub.io/enable-auth` annotation values. If the authentication posture does not match across members, the controller emits an `AuthPostureMismatch` warning event. Check for mismatch events by running:

    ```terminal
    $ oc get events -n <namespace> --field-selector reason=AuthPostureMismatch
    ```

## Next steps

-   [Monitor per-version inference metrics during controlled deployment](#monitoring-per-version-inference-metrics)
-   [Promote or roll back a controlled deployment](#promoting-or-rolling-back-a-controlled-deployment)
