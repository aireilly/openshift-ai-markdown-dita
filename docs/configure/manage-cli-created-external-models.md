---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Dashboard management of CLI- and YAML-created registrations {#manage-cli-created-external-models}

Understand how CLI- and YAML-created external model registrations can be viewed, edited, and deleted in the dashboard, and how to inspect their MaaS registration state.

The dashboard workflow is compatible with the supported CLI and YAML paths. Resources created with the canonical `inference.opendatahub.io` API appear in the dashboard and can be edited or deleted there. Use the CLI and YAML paths when you need to configure fields that are not exposed in the dashboard or inspect generated resources.

The dashboard reads external model resources and shows model, provider, and reconciliation information. Expanded provider details include the endpoint, path, authentication method, credential Secret name, API format, target model ID, and routing weight. Use these values to compare a CLI-created resource with its configuration.

Use the following confirmed checks to inspect resources created by the CLI or YAML workflow:

```terminal
$ oc get externalproviders.inference.opendatahub.io -n <namespace>
$ oc get externalmodels.inference.opendatahub.io -n <namespace>
$ oc get maasmodelref -n <namespace>
$ oc get maasmodelref <model-ref-name> -n <namespace> -o jsonpath='{.status.phase}'
```

For a registered external model, verify the model in the MaaS model list. Registration does not grant access until a subscription and matching authorization policy are configured.

Legacy `maas.opendatahub.io` external models are migrated when a matching `inference.opendatahub.io` `ExternalModel` is ready. The legacy resource reports a `Migrated` phase, and the legacy networking resources are removed after the canonical model registers its route.

If a CLI-created registration is not visible, compare the target project, API group, provider reference, and resource status. Do not delete and recreate the registration as a first response. Correct the resource or use the dashboard after confirming that it uses the canonical API.

## Additional resources

-   [Edit an external provider or model in the dashboard](edit-external-provider-or-model.md)
-   [Delete an external provider or model in the dashboard](delete-external-provider-or-model.md)
-   [External model management troubleshooting](troubleshoot-external-model-management.md)
