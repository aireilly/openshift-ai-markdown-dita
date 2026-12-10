---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Revoke API keys by username {#revoke-api-keys-by-username}

Revoke all Models-as-a-Service API keys for a specific user across all their subscriptions. This operation is typically performed during user offboarding or when a user's access needs to be immediately terminated.

## Prerequisites

-   You have administrator privileges.
-   You have a valid authentication token.
-   You know the username whose API keys you want to revoke.

## About this task

Username-scoped bulk revocation invalidates all active API keys associated with a specific user. After revocation, the user cannot use any of their existing API keys to access model inference endpoints. This operation respects tenant scoping and requires administrator authorization for cross-user revocation.

## Procedure

1.  Retrieve the MaaS gateway hostname.

    ```
    $ oc get gateway maas-default-gateway -n openshift-ingress -o jsonpath='{.spec.listeners[0].hostname}{"\n"}'
    ```

    The command returns the MaaS gateway hostname, which you will use in subsequent API requests.

2.  Retrieve your authentication token.

    ```
    $ oc whoami -t
    ```

    The command returns your OpenShift authentication token.

3.  Optional: Search for API keys by username to confirm the target user has active keys.

    ```
    $ curl -sS \
      -X POST https://<gateway-hostname>/maas-api/v1/api-keys/search \
      -H "Authorization: Bearer <token>" \
      -H "Content-Type: application/json" \
      -d '{
        "filters": {"username": "<target-username>", "status": ["active"]}
      }'
    ```

    where:

    -   `<gateway-hostname>` specifies the MaaS gateway hostname from step 1.
    -   `<token>` specifies your authentication token from step 2.
    -   `<target-username>` specifies the username to search for.
    The command returns active API keys for the specified user.

4.  Preview the impact using dry-run mode.

    ```
    $ curl -sS \
      -X POST https://<gateway-hostname>/maas-api/v1/api-keys/bulk-revoke \
      -H "Authorization: Bearer <token>" \
      -H "Content-Type: application/json" \
      -d '{
        "username": "<target-username>",
        "dryRun": true
      }'
    ```

    where:

    -   `<gateway-hostname>` specifies the MaaS gateway hostname from step 1.
    -   `<token>` specifies your authentication token from step 2.
    -   `<target-username>` specifies the username of the user whose API keys should be revoked.
    The response includes the count of keys that would be revoked and a message confirming this is a dry run, allowing you to assess the impact before execution.

    ```
    {"revokedCount":3,"message":"Dry run: 3 active key(s) would be revoked for user XYZ","dryRun":true}
    ```

5.  Review the revoked count to ensure the operation targets the correct user.

6.  Execute the bulk revocation operation.

    ```
    $ curl -sS \
      -X POST https://<gateway-hostname>/maas-api/v1/api-keys/bulk-revoke \
      -H "Authorization: Bearer <token>" \
      -H "Content-Type: application/json" \
      -d '{
        "username": "<target-username>"
      }'
    ```

    where:

    -   `<gateway-hostname>` specifies the MaaS gateway hostname from step 1.
    -   `<token>` specifies your authentication token from step 2.
    -   `<target-username>` specifies the username of the user whose API keys should be revoked.
    The API returns the count of revoked keys. A structured audit log entry is created with the actor, scope, target username, and tenant information.

    ```
    {"revokedCount":3,"message":"Successfully revoked 3 active API key(s) for user XYZ"}
    ```


## Verification

All active API keys for the specified user are revoked and can no longer be used for model inference. Subsequent inference requests using revoked keys are rejected with a 401 or 403 error before reaching the model endpoint.

## Next steps

-   Search for all active keys for the user to validate that no keys remain active.

    ```
    $ curl -sS \
        -X POST https://<gateway-hostname>/maas-api/v1/api-keys/search \
        -H "Authorization: Bearer <token>" \
        -H "Content-Type: application/json" \
        -d '{
          "filters": {"username": "<target-username>", "status": ["active"]}
        }' | jq '.data | length'
    ```

    The command returns 0 if all keys were successfully revoked.

-   Verify that inference requests using the revoked keys are denied.
