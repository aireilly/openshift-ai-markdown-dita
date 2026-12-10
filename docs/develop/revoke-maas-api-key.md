---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Revoke an API key {#revoke-maas-api-key}

In Red Hat OpenShift AI, you can revoke Models-as-a-Service \(MaaS\) API keys that you no longer need or that might have been exposed. Revoke keys in the OpenShift AI dashboard or the MaaS Portal. Use the procedure for the interface that you use.

## Prerequisites

-   You have access to the OpenShift AI dashboard or the MaaS Portal.
-   You have at least one API key.
-   The key you want to revoke has not already been revoked or expired.

## About this task

!!! important
    Revoking an API key is permanent and cannot be undone. Applications and services using the revoked key lose access and receive `401 Unauthorized` responses.

Revoking a key prevents future inference requests that use it after the change is enforced.

## Verification

-   The revoked key shows a **Revoked** status and can no longer be used for authentication.
-   Attempting to use the revoked key in an API request returns a `401 Unauthorized` response with the error code `invalid_api_key`.

## Next steps

-   Update any applications that used the revoked key with another authorized key.
-   [Create an API key](create-user-api-key.md)
