---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Create a subscription using YAML {#create-maas-subscription-yaml}

You can create a Models-as-a-Service \(MaaS\) subscription by defining a `MaaSSubscription` custom resource in YAML and applying it using OpenShift CLI \(`oc`\). This approach is useful for GitOps workflows and automation.

## Prerequisites

-   You have cluster administrator privileges for the OpenShift cluster where OpenShift AI is installed.
-   You have access to OpenShift CLI \(`oc`\).
-   You have deployed Models-as-a-Service.
-   You have published at least one model to Models-as-a-Service \(MaaS\).

## Procedure

1.  Create a YAML file defining the `MaaSSubscription` custom resource:

    ```yaml
    apiVersion: maas.opendatahub.io/v1alpha1
    kind: MaaSSubscription
    metadata:
      name: <subscription-name>
      namespace: models-as-a-service
    spec:
      owner:
        groups:
          - kind: Group
            name: <group-1>
          - kind: Group
            name: <group-2>
        users:
          - <user-1>
          - <user-2>
      modelRefs:
        - name: <model-name>
          namespace: <model-namespace>
          tokenRateLimits:
            - limit: <token-limit>
              window: "<time-window>"
            - limit: <token-limit>
              window: "<time-window>"
      priority: <priority-level>
    ```

    where:

    `metadata.name`
    :   Specifies the Kubernetes resource name for the subscription.

    `metadata.namespace`
    :   Specifies the namespace where the subscription is created. For the default tenant, use `models-as-a-service`. For a non-default tenant, use the tenant namespace `ai-tenant-<tenant_name>`.

    `spec.owner.groups`
    :   Lists the groups whose members can use this subscription. Each group entry requires `kind: Group` and a `name` field that references an OpenShift Group object or external OIDC group.

    `spec.owner.users`
    :   Lists individual users who can use this subscription. Users must be valid Kubernetes user identities.

    `spec.modelRefs`
    :   Defines the models available in this subscription with their token rate limits.

    `spec.modelRefs.name`
    :   Specifies the `MaaSModelRef` resource name.

    `spec.modelRefs.namespace`
    :   Specifies the namespace containing the `MaaSModelRef` resource.

    `spec.modelRefs.tokenRateLimits`
    :   Configures token consumption limits with time windows. At least one rate limit is required per model.

    `spec.modelRefs.tokenRateLimits.limit`
    :   Specifies the maximum number of tokens allowed within the time window.

    `spec.modelRefs.tokenRateLimits.window`
    :   Specifies the time window for the rate limit. Supported units: `s` \(seconds\), `m` \(minutes\), `h` \(hours\). Pattern: `1-9999` followed by a unit \(for example, `30s`, `5m`, `1h`, `24h`\).

    `spec.priority`
    :   Sets the subscription priority level when a user has multiple subscriptions. Higher numbers indicate higher priority. Default: `0`.

        !!! note
            At least one of `groups` or `users` must be specified under `owner`. Multiple token rate limits can be configured for each model to enforce different time windows \(for example, per-minute and per-day limits\).

        !!! important
            The `window` field no longer accepts `d` \(days\) as a unit. Use hours instead. For example, use `24h` instead of `1d`, or `168h` for a week.

        The following example shows a sample configuration:

        ```yaml
        apiVersion: maas.opendatahub.io/v1alpha1
        kind: MaaSSubscription
        metadata:
          name: data-science-team
          namespace: models-as-a-service
        spec:
          owner:
            groups:
              - kind: Group
                name: data-scientists
              - kind: Group
                name: ml-engineers
            users:
              - alice@example.com
          modelRefs:
            - name: llama-3-8b-instruct
              namespace: model-serving
              tokenRateLimits:
                - limit: 1000000
                  window: "1h"
                - limit: 5000000
                  window: "24h"
            - name: granite-7b-lab
              namespace: model-serving
              tokenRateLimits:
                - limit: 500000
                  window: "1h"
          priority: 10
        ```

2.  Apply the YAML file:

    ```terminal
    $ oc apply -f <subscription-file>.yaml
    ```

3.  Create a matching authorization policy:

    ```terminal
    $ oc apply -f - <<EOF
    apiVersion: maas.opendatahub.io/v1alpha1
    kind: MaaSAuthPolicy
    metadata:
      name: <policy-name>
      namespace: models-as-a-service
    spec:
      subjects:
        groups:
          - name: <group-1>
          - name: <group-2>
        users:
          - <user-1>
          - <user-2>
      modelRefs:
        - name: <model-name>
          namespace: <model-namespace>
    EOF
    ```

    Authorization policies are required in addition to subscriptions to grant API gateway access.


## Verification

-   Verify that the subscription was created:

    ```terminal
    $ oc get maassubscription <subscription-name> -n models-as-a-service
    ```

-   Check the subscription status:

    ```terminal
    $ oc get maassubscription <subscription-name> -n models-as-a-service -o jsonpath='{.status.phase}'
    ```

    Expected output: `Ready`


## Next steps

-   [Create an authorization policy using YAML](create-maas-authorization-policy-yaml.md)
