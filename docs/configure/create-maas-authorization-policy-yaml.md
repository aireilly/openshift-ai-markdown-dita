---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Create an authorization policy using YAML {#create-maas-authorization-policy-yaml}

You can create a Models-as-a-Service \(MaaS\) authorization policy by defining a `MaaSAuthPolicy` custom resource in YAML and applying it using OpenShift CLI \(`oc`\). Authorization policies grant groups and users access to model endpoints through the API gateway. Subscriptions control token quota limits separately from gateway access.

## Prerequisites

-   You have cluster administrator privileges for the OpenShift cluster where OpenShift AI is installed.
-   You have access to OpenShift CLI \(`oc`\).
-   You have deployed Models-as-a-Service.
-   At least one MaaS subscription exists for the groups and models that you plan to authorize.

## Procedure

1.  Create a YAML file defining the `MaaSAuthPolicy` custom resource:

    ```yaml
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
        - name: <model-name-1>
          namespace: <model-namespace>
        - name: <model-name-2>
          namespace: <model-namespace>
    ```

    where:

    `metadata.name`
    :   Specifies the Kubernetes resource name for the authorization policy.

    `metadata.namespace`
    :   Specifies the namespace where the authorization policy is created. For the default tenant, use `models-as-a-service`. For a non-default tenant, use the tenant namespace `ai-tenant-<tenant_name>`.

    `spec.subjects.groups`
    :   Lists the groups authorized to access model endpoints. Each group entry requires a `name` field that references a Kubernetes Group object or external OIDC group.

    `spec.subjects.users`
    :   Lists the individual users authorized to access model endpoints. Users must be valid Kubernetes user identities.

    `spec.modelRefs`
    :   Defines the model endpoints that authorized subjects can access.

    `spec.modelRefs.name`
    :   Specifies the `MaaSModelRef` resource name.

    `spec.modelRefs.namespace`
    :   Specifies the namespace containing the `MaaSModelRef` resource.

        !!! note
            The authorization policy uses OR logic: any matching group or user grants access to all specified models. At least one of `groups` or `users` must be specified under `subjects`.

        The following example shows a sample configuration:

        ```yaml
        apiVersion: maas.opendatahub.io/v1alpha1
        kind: MaaSAuthPolicy
        metadata:
          name: ml-team-auth-policy
          namespace: models-as-a-service
        spec:
          subjects:
            groups:
              - name: ml-engineers
              - name: data-scientists
            users:
              - alice@example.com
          modelRefs:
            - name: llama-3-8b-instruct
              namespace: model-serving
            - name: granite-7b-lab
              namespace: model-serving
        ```

2.  Optional: Add metering metadata for billing attribution and cost tracking:

    ```yaml
    apiVersion: maas.opendatahub.io/v1alpha1
    kind: MaaSAuthPolicy
    metadata:
      name: <policy-name>
      namespace: models-as-a-service
    spec:
      subjects:
        groups:
          - name: <group-name>
      modelRefs:
        - name: <model-name>
          namespace: <model-namespace>
      meteringMetadata:
        organizationId: <organization-id>
        costCenter: <cost-center>
        labels:
          <key>: <value>
    ```

    where:

    `meteringMetadata.organizationId`
    :   Specifies the organization identifier for billing purposes.

    `meteringMetadata.costCenter`
    :   Specifies the cost center for billing attribution.

    `meteringMetadata.labels`
    :   Provides additional key-value pairs for tracking and reporting.

3.  Apply the YAML file:

    ```terminal
    $ oc apply -f <auth-policy-file>.yaml
    ```

    !!! important
        Authorization policies and subscriptions are independent resources. If you modify a subscription to add or remove groups or models, you must manually update the corresponding authorization policy to keep them synchronized.


## Verification

-   Verify that the authorization policy was created:

    ```terminal
    $ oc get maasauthpolicy <policy-name> -n models-as-a-service
    ```

-   Check the authorization policy status:

    ```terminal
    $ oc get maasauthpolicy <policy-name> -n models-as-a-service -o jsonpath='{.status.phase}'
    ```

    Expected output: `Active`

-   Verify that authorized users can access the models:

    ```terminal
    $ curl -H "Authorization: Bearer <api-key>" \
      https://<maas-gateway-url>/maas-api/v1/models
    ```


## Next steps

-   [Manage API keys using the Models-as-a-Service API](manage-api-keys-using-api.md)
