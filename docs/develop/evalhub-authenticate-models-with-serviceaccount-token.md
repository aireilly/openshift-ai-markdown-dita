---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Authenticate models with a ServiceAccount token {#evalhub-authenticate-models-with-serviceaccount-token}

For models served with KServe and protected by kube-rbac-proxy, EvalHub can use automatic `ServiceAccount` token injection.

## Procedure

-   Create a RoleBinding granting the job `ServiceAccount` access to the model’s InferenceService.

    For more information about creating a `ServiceAccount` and RoleBinding for model authentication, see [Making authenticated inference requests](../secure/making-authenticated-inference-requests-to-llmd.md) in *Deploying models with distributed inference*.
