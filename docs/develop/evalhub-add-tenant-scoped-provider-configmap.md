---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Add a tenant-scoped provider by using a ConfigMap {#evalhub-add-tenant-scoped-provider-configmap}

Add a custom evaluation provider scoped to your per-tenant EvalHub instance by creating a labeled `ConfigMap` in the instance namespace. Tenant-scoped providers appear alongside system providers and do not require cluster administrator privileges.

## Prerequisites

-   You deployed a per-tenant EvalHub instance with `spec.tenancy: single` in your namespace.
-   You have `namespace-admin` or `edit` role permissions in the namespace where you want to deploy EvalHub.

## About this task

Changes to tenant provider `ConfigMaps` apply automatically within one reconciliation cycle without editing the EvalHub custom resource.

## Procedure

1.  Create a `ConfigMap` in the instance namespace with the `trustyai.opendatahub.io/evalhub-provider-type: tenant` label:

    ```yaml
    apiVersion: v1
    kind: ConfigMap
    metadata:
      name: evalhub-provider-my-custom-provider
      namespace: <namespace>
      labels:
        trustyai.opendatahub.io/evalhub-provider-type: tenant
        trustyai.opendatahub.io/evalhub-provider-name: my-custom-provider
    data:
      my-custom-provider.yaml: |
        id: my-custom-provider
        name: My Custom Provider
        description: Custom evaluation framework for domain-specific benchmarks.
        runtime:
          k8s:
            image: quay.io/my-org/my-adapter:latest
            cpu_request: "500m"
            memory_request: "512Mi"
            cpu_limit: "2000m"
            memory_limit: "4Gi"
        benchmarks:
          - id: domain_accuracy
            name: Domain Accuracy
            category: general
            metrics:
              - accuracy
              - f1
            primary_score:
              metric: accuracy
              lower_is_better: false
            pass_criteria:
              threshold: 0.8
    ```

    where:

    `trustyai.opendatahub.io/evalhub-provider-type: tenant`
    :   Specifies that this is a tenant-scoped provider. The operator discovers `ConfigMap` resources with this label in the instance namespace and mounts them into the EvalHub deployment at `/config/providers/tenant/` separatly from system providers.

    `trustyai.opendatahub.io/evalhub-provider-name`
    :   Specifies a unique name that identifies the provider.

2.  Apply the `ConfigMap`:

    ```terminal
    $ oc apply -f evalhub-provider-my-custom-provider.yaml
    ```

    The operator detects the new `ConfigMap`, updates the EvalHub deployment volume mounts, and triggers a rolling restart. The EvalHub server loads the provider automatically.


## Verification

The tenant-scoped provider is now available to your EvalHub instance.

## Next steps

**Verification**

1.  Confirm that the `ConfigMap` was created:

    ```terminal
    $ oc get configmap evalhub-provider-my-custom-provider -n <namespace>
    ```

2.  Confirm the custom provider is loaded:

    ```terminal
    $ curl -sS -k \
        -H "Authorization: Bearer $TOKEN" \
        -H "X-Tenant: <namespace>" \
        $EVALHUB_URL/api/v1/evaluations/providers/my-custom-provider | jq .name
    ```

    The output returns `"My Custom Provider"`.


<related-links>
&#10;    <link format="markdown" href="evalhub-add-tenant-scoped-provider-configmap.md" scope="local"/>&#10;    <link href="evalhub-deploy-per-tenant-proc.md" format="markdown">&#10;      <linktext>Deploy a per-tenant EvalHub instance</linktext>&#10;    </link>&#10;  
</related-links>
