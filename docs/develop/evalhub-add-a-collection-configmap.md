---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Add a collection by using a ConfigMap {#evalhub-add-a-collection-configmap}

Add providers at the Operator level by creating a `ConfigMap` in the Operator namespace with the appropriate labels. The TrustyAI Operator discovers the `ConfigMap` by its labels and then mounts the `ConfigMap` into the EvalHub deployment automatically.

## Prerequisites

-   You have a running EvalHub deployment.
-   You have cluster administrator privileges or permissions to create `ConfigMap` resources in the operator namespace.
-   You have permissions to edit the EvalHub custom resource.
-   You know which provider-benchmark pairs you want to include in the collection. See [evalhub-list-providers-and-benchmarks.md\#](evalhub-list-providers-and-benchmarks.md).

## About this task

Collections registered this way are system-owned, read-only, and available to all tenants. To create a tenant-scoped collection that can be updated or deleted, use the REST API instead. See [evalhub-create-a-custom-collection.md\#](evalhub-create-a-custom-collection.md).

## Procedure

1.  Create a `ConfigMap` in the EvalHub custom resource namespace with the collection definition:

    `evalhub-collection-my-eval-suite.yaml`

    ```yaml
    apiVersion: v1
    kind: ConfigMap
    metadata:
      name: evalhub-collection-my-eval-suite
      namespace: <evalhub_namespace>
      labels:
        trustyai.opendatahub.io/evalhub-collection-type: system
        trustyai.opendatahub.io/evalhub-collection-name: my-eval-suite
    data:
      my-eval-suite.yaml: |
        id: my-eval-suite
        name: My Evaluation Suite
        category: general
        description: Custom evaluation suite for internal model validation.
        pass_criteria:
          threshold: 0.7
        benchmarks:
          - id: mmlu
            provider_id: lm_evaluation_harness
            weight: 2
            primary_score:
              metric: acc_norm
              lower_is_better: false
            pass_criteria:
              threshold: 0.6
          - id: hellaswag
            provider_id: lm_evaluation_harness
            weight: 1
            primary_score:
              metric: acc_norm
              lower_is_better: false
            pass_criteria:
              threshold: 0.7
    ```

2.  Apply the `evalhub-collection-my-eval-suite.yaml`:

    ```terminal
    $ oc apply -f evalhub-collection-my-eval-suite.yaml
    ```

3.  Reference the collection in your EvalHub custom resource by adding the collection name to the `spec.collections` list:

    Example `spec.collections` fragment:

    ```yaml
    spec:
      collections:
        - leaderboard-v2
        - safety-and-fairness-v1
        - my-eval-suite
    ```

    For the full EvalHub custom resource structure, see [evalhub-deploy-with-the-trustyai-operator.md\#](evalhub-deploy-with-the-trustyai-operator.md).

    The operator mounts collection `ConfigMap`\(s\) at `/etc/evalhub/config/collections`.


## Verification

1.  Confirm that the `ConfigMap` was created:

    ```terminal
    $ oc get configmap evalhub-collection-my-eval-suite -n <evalhub_namespace>
    ```

2.  Check that the EvalHub deployment has restarted and is ready:

    ```terminal
    $ oc get pods -l app=eval-hub -n <evalhub_namespace>
    ```

3.  List collections and confirm the custom collection is present:

    ```terminal
    $ curl -s -H "Authorization: Bearer $TOKEN" -H "X-Tenant: <namespace>" \
        $EVALHUB_URL/api/v1/evaluations/collections/my-eval-suite | jq .name
    ```

    The output should return `"My Evaluation Suite"`.
