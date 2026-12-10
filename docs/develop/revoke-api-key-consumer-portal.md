---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Revoke an API key in the MaaS Portal {#revoke-api-key-consumer-portal}

Revoke an API key that is no longer needed or that might have been exposed.

## Prerequisites

Your administrator must provide the portal URL and sign-in instructions.

## About this task

You can view and revoke your own API keys. When tenant-wide key management is enabled, a tenant admin can also view and revoke keys for users in the tenant. Revoking a key prevents future inference requests that use it after the change is enforced.

## Procedure

1.  Sign in to the MaaS Portal using the instructions from your administrator.

2.  Open **API keys**.

3.  Find the key that you want to revoke and select its revoke action.

4.  Confirm the revocation if the MaaS Portal prompts you.


## Verification

Update any applications that used the revoked key with another authorized key. To create an API key, see [Create an API key in the MaaS Portal](generate-api-key-consumer-portal.md).
