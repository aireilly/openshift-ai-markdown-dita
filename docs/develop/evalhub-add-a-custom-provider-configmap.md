---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Add a custom provider by using a ConfigMap {#evalhub-add-a-custom-provider-configmap}

Add providers at the Operator level by creating a `ConfigMap` in the Operator namespace with the appropriate labels. The TrustyAI Operator discovers the `ConfigMap` by its labels and then mounts the `ConfigMap` into the EvalHub deployment automatically.

## Prerequisites

-   You have a running EvalHub deployment.
-   You have a container image for your custom adapter. See [evalhub-write-a-custom-evaluation-adapter.md\#](evalhub-write-a-custom-evaluation-adapter.md).
-   You have cluster administrator privileges or permissions to create `ConfigMap` resources in the operator namespace.
-   You have permissions to edit the EvalHub custom resource.

## About this task

Providers registered this way are system-owned, read-only, and available to all tenants. To register a tenant-scoped provider that can be updated or deleted, use the REST API instead. See [evalhub-add-a-custom-provider-api.md\#](evalhub-add-a-custom-provider-api.md).

## Procedure

1.  Create a `ConfigMap` in the EvalHub custom resource namespace with the provider definition:

    `evalhub-provider-my-custom-provider.yaml`

    ```yaml
    apiVersion: v1
    kind: ConfigMap
    metadata:
      name: evalhub-provider-my-custom-provider
      namespace: <evalhub_namespace>
      labels:
        trustyai.opendatahub.io/evalhub-provider-type: system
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

    If your custom provider requires GPU resources, see [Configure GPU resources for an evaluation provider](evalhub-configure-provider-gpu-resources.md) for details.

2.  Apply the created `ConfigMap`:

    ```terminal
    $ oc apply -f evalhub-provider-my-custom-provider.yaml
    ```

3.  Reference the provider name in your EvalHub custom resource by adding it to the `spec.providers` list:

    Example `spec.providers` fragment:

    ```yaml
    spec:
      providers:
        - lm-evaluation-harness
        - garak
        - my-custom-provider
    ```

    For the full EvalHub custom resource structure, see [evalhub-deploy-with-the-trustyai-operator.md\#](evalhub-deploy-with-the-trustyai-operator.md).

    The operator copies the `ConfigMap` to the instance namespace and mounts it as a projected volume at `/etc/evalhub/config/providers`. The EvalHub server loads all provider YAML files from this directory at startup.


## Verification

1.  Confirm that the `ConfigMap` was created:

    ```terminal
    $ oc get configmap evalhub-provider-my-custom-provider -n <evalhub_namespace>
    ```

2.  Check that the EvalHub deployment has restarted and is ready:

    ```terminal
    $ oc get pods -l app=eval-hub -n <evalhub_namespace>
    ```

3.  Confirm the custom provider is loaded:

    ```terminal
    $ curl -s -H "Authorization: Bearer $TOKEN" -H "X-Tenant: <namespace>" \
        $EVALHUB_URL/api/v1/evaluations/providers/my-custom-provider | jq .name
    ```

    The output should return `"My Custom Provider"`.
