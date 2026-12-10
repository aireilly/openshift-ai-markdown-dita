---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# External model management troubleshooting {#troubleshoot-external-model-management}

Use the dashboard, resource status, authorization, and MaaS registration evidence to diagnose external provider and model management problems.

## Collect safe diagnostic evidence {#collect-safe-diagnostic-evidence .section}

Record the target namespace, resource names, visible dashboard status, relevant Kubernetes events, and the status conditions of the provider, model, or model reference. Do not copy, display, or request Secret values.

## The credential reference cannot be selected or the provider cannot authenticate {#credential-reference-problem .section}

Confirm that the referenced Secret exists in the target namespace and is labeled `inference.llm-d.ai/ipp-managed=true`. The Secret must contain the provider credential under the `api-key` data key.

If the Secret is not eligible, create a new provider credential Secret in the dashboard or apply the required label and data key to an existing Secret. Do not display the credential value in support data.

## The dashboard reports an authorization failure {#authorization-failure .section}

A `403 Forbidden` response indicates that the dashboard request was not authorized for the target resource or namespace. Verify that the user has the required permissions for the create, update, or delete operation on the relevant resources.

Compare the failing operation with a read-only operation to determine whether the missing permission is specific to mutation. The user must have permission to manage the relevant project-scoped `ExternalProvider` and `ExternalModel` resources.

## The Kubernetes API rejects the registration {#api-rejection .section}

Check that required values are present and that the values match the authoritative CRD schema. Compare the provider type, endpoint representation, target model identifier, API format, provider reference, request path, and routing weight with the field reference.

Correct the endpoint, API format, path, target model ID, provider reference, or weight that the status message identifies. The endpoint must be a fully qualified domain name without a scheme or path, and the request path must be absolute.

## The provider or model remains pending or failed {#resource-pending-or-failed .section}

Inspect the resource status and condition details:

```terminal
$ oc get externalproviders.inference.opendatahub.io <provider-name> -n <namespace>
$ oc get externalmodels.inference.opendatahub.io <model-name> -n <namespace>
$ oc get externalproviders.inference.opendatahub.io <provider-name> -n <namespace> -o yaml
$ oc get externalmodels.inference.opendatahub.io <model-name> -n <namespace> -o yaml
```

Inspect generated networking resources when routing fails:

```terminal
$ oc get service,httproute,serviceentry,destinationrule -n <namespace>
```

Use the reported condition details to identify missing references, invalid values, or a provider that is not ready. Correct the configuration and wait for the resource to reconcile.

## A CLI-created resource does not appear or has unexpected values {#cli-resource-not-visible .section}

Check the project, API group, provider reference, target model ID, API format, and status against the resource created by the CLI or YAML workflow. Canonical resources use the `inference.opendatahub.io` API.

For a legacy `maas.opendatahub.io` resource, check its migration status. The controller reports `Migrated` after the canonical resource publishes its route.

## The dashboard warns about provider dependencies {#provider-dependency-warning .section}

List the external models that reference the provider and review their registration state before deleting the provider:

```terminal
$ oc get externalmodels.inference.opendatahub.io -n <namespace>
```

Update or delete the dependent models before deleting the provider. Deleting the provider can make every dependent model unavailable.

## The registered model is missing from MaaS {#published-model-missing .section}

Verify that the `MaaSModelRef` exists in the target namespace, references the external model by using `kind: ExternalModel`, and reports a usable status:

```terminal
$ oc get maasmodelref <model-ref-name> -n <namespace>
$ oc get maasmodelref <model-ref-name> -n <namespace> -o jsonpath='{.status.phase}'
$ oc get maasmodelref <model-ref-name> -n <namespace> -o jsonpath='{.status.conditions}'
```

A missing or unready backend can prevent the model from appearing in MaaS. After the model reference is ready, verify the model in the MaaS model list. Remember that a model reference does not grant user access; a subscription and matching authorization policy are separate requirements.

## Additional resources

-   [Dashboard management of CLI- and YAML-created registrations](manage-cli-created-external-models.md)
-   [External provider and model fields in the dashboard](external-provider-and-model-fields.md)
