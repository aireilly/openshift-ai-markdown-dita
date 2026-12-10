---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Bulk API key revocation endpoint reference {#bulk-revoke-api-reference}

The `/maas-api/v1/api-keys/bulk-revoke` endpoint enables administrators to revoke multiple Models-as-a-Service API keys in a single operation.

## Endpoint details {.section}

| Property | Value |
|---|---|
| HTTP method | POST |
| Endpoint path | `/maas-api/v1/api-keys/bulk-revoke` |
| Authorization | Requires platform administrator privileges with delete permissions on MaaS API secrets. Subscription-scoped operations require administrator Subject Access Review approval. |
| Content type | `application/json` |

## Request body parameters {.section}

| Parameter | Type | Required | Description |
|---|---|---|---|
| `username` | String | Conditional | Specifies the username whose API keys should be revoked. Mutually exclusive with `subscription`. Exactly one of `username` or `subscription` must be provided. |
| `subscription` | String | Conditional | Specifies the subscription whose API keys should be revoked. Mutually exclusive with `username`. Exactly one of `username` or `subscription` must be provided. |
| `dryRun` | Boolean | Optional | When set to `true`, performs a preview of the revocation operation without actually revoking keys. Returns the count of affected key IDs. Default is `false`. |

## Response format {.section}

Dry-run response:

```
{
  "revokedCount": 3,
  "message": "Dry run: 3 active key(s) would be revoked for subscription test-sy1",
  "dryRun": true
}
```

Successful revocation response:

```
{
  "revokedCount": 3,
  "message": "Successfully revoked 3 active API key(s) for subscription test-sy1"
}
```

where:

-   `revokedCount` specifies the number of API keys that were revoked or would be revoked in dry-run mode.
-   `message` specifies a human-readable message describing the revocation result.
-   `dryRun` specifies whether this was a preview operation. Only included in dry-run responses.

## Error responses {.section}

| Status code | Description |
|---|---|
| 400 Bad Request | Both `username` and `subscription` were provided, or neither was provided. Exactly one scope parameter must be specified. |
| 403 Forbidden | The caller does not have administrator privileges required for the operation, or the Subject Access Review check failed for subscription-scoped revocation. |

## Audit log format {.section}

All bulk revocation operations generate structured JSON audit logs with the following fields:

| Field | Description |
|---|---|
| `body` | Always `AUDIT bulk-revoke` for revocation audit events. |
| `timestamp` | ISO 8601 timestamp of the revocation event. |
| `audit.action` | Always `bulk-revoke` for this endpoint. |
| `audit.actor` | SHA-256 hash of the authenticated user who performed the revocation. |
| `audit.tenant` | The tenant context in which the revocation occurred. |
| `audit.targetUser` | SHA-256 hash of the target username for user-scoped revocations. Set to `<empty>` for subscription-scoped revocations. |
| `audit.targetSubscription` | SHA-256 hash of the target subscription for subscription-scoped revocations. Set to `<empty>` for user-scoped revocations. |
| `audit.revokedCount` | The number of keys revoked in the operation. |
| `tenant_name` | The tenant name. |
| `tenant_namespace` | The tenant namespace. |
| `gateway_name` | The gateway name. |
| `request_id` | Unique identifier for the API request. |

!!! note
    Usernames and subscription names are hashed using SHA-256 for privacy. Audit logs do not contain plaintext API key values or unhashed user identifiers.
