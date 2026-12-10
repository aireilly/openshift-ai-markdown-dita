---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Add a tenant-scoped collection by using a ConfigMap {#evalhub-add-tenant-scoped-collection-configmap}

Add a custom benchmark collection scoped to your per-tenant EvalHub instance by creating a labeled `ConfigMap` in the instance namespace. Tenant-scoped collections appear alongside system collections and do not require cluster administrator privileges.

## Prerequisites

-   Per-tenant EvalHub is deployed with `spec.tenancy: single` in your namespace.
-   You have `namespace-admin` or `edit` permissions in the namespace where EvalHub is deployed.
-   You understand the collection YAML schema and have identified the providers and benchmarks you need.

## Procedure

1.  Create a `ConfigMap` in the instance namespace with the `trustyai.opendatahub.io/evalhub-collection-type: tenant` label:

    ```yaml
    apiVersion: v1
    kind: ConfigMap
    metadata:
      name: evalhub-collection-my-eval-suite
      namespace: <namespace>
      labels:
        trustyai.opendatahub.io/evalhub-collection-type: tenant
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

    where:

    `trustyai.opendatahub.io/evalhub-collection-type: tenant`
    :   Specifies that this is a tenant-scoped collection. The operator discovers `ConfigMap` resources with this label in the instance namespace and mounts them into the EvalHub deployment at `/config/collections/tenant/`, separate from system collections.

    `trustyai.opendatahub.io/evalhub-collection-name`
    :   Specifies a unique name that identifies this collection.

2.  Apply the `ConfigMap`:

    ```terminal
    $ oc apply -f evalhub-collection-my-eval-suite.yaml
    ```

    The operator detects the new `ConfigMap`, updates the EvalHub deployment volume mounts, and triggers a rolling restart. The EvalHub server loads the collection automatically.


## Verification

The tenant-scoped collection is now available to your EvalHub instance.

## Next steps

**Verification**

1.  Confirm that the `ConfigMap` was created:

    ```terminal
    $ oc get configmap evalhub-collection-my-eval-suite -n <namespace>
    ```

2.  Confirm the custom collection is loaded:

    ```terminal
    $ curl -sS -k \
        -H "Authorization: Bearer $TOKEN" \
        -H "X-Tenant: <namespace>" \
        $EVALHUB_URL/api/v1/evaluations/collections/my-eval-suite | jq .name
    ```

    The output returns `"My Evaluation Suite"`.


## Additional resources

-   [Deploy a per-tenant EvalHub instance](evalhub-deploy-per-tenant-proc.md)
