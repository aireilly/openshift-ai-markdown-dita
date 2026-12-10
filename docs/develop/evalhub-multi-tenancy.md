---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# EvalHub multi-tenancy {#evalhub-multi-tenancy}

EvalHub is a multi-tenant service. All API requests, except requests to `/api/v1/health`, must include the `X-Tenant` header, which identifies the target namespace. Resources such as jobs, providers, and collections are scoped to the tenant specified in this header.

When using `curl`, include the `-H "X-Tenant: <namespace>"` header in each request.

When using the Python SDK, set the tenant at client initialization:

```python
from evalhub import SyncEvalHubClient

client = SyncEvalHubClient(
    base_url="https://evalhub.example.com",
    tenant="my-namespace"
)
```

When using the CLI, configure the tenant in your connection profile. The CLI stores connection settings in named profiles at `~/.config/evalhub/config.yaml`. Settings are persistent across commands. Use `--profile <name>` to override the active profile at runtime.

```terminal
$ evalhub config set tenant my-namespace
```

All API requests must also include an `Authorization: Bearer $TOKEN` header. The `curl` examples in this guide assume you have stored the EvalHub route URL in the `EVALHUB_URL` environment variable and a valid bearer token in the `TOKEN` environment variable.

## Additional resources

-   [For information about setting up tenant namespaces and granting access, see EvalHub multi-tenancy and RBAC section.](evalhub-multi-tenancy-and-rbac.md)
-   [For information about obtaining the route URL, see Deploy EvalHub with the TrustyAI Operator section.](evalhub-deploy-with-the-trustyai-operator.md)
-   [For information about obtaining a bearer token, see Grant access to EvalHub section.](evalhub-grant-access-to-evalhub.md)
