---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Revoke API keys by subscription {#revoke-api-keys-by-subscription}

Revoke all Models-as-a-Service API keys associated with a specific subscription, regardless of which user created them. This operation is typically performed during subscription decommissioning or when access to a subscription needs to be immediately terminated.

## Prerequisites

-   You have cluster administrator privileges.
-   You have a valid authentication token.
-   You know the subscription name whose API keys you want to revoke.

## About this task

Subscription-scoped bulk revocation invalidates all active API keys bound to a specific subscription. This operation requires administrator authorization and affects all users who have created keys for the subscription. After revocation, no user can access model inference using keys from the decommissioned subscription. Administrators must notify affected users that their API keys for the subscription have been revoked.

!!! important
    Subscription-scoped revocation affects all users with keys for that subscription. Use dry-run mode to preview the impact before executing this operation.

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

3.  Optional: List available subscriptions to identify the target subscription name.

    ```
    $ curl -sS \
      -H "Authorization: Bearer <token>" \
      https://<gateway-hostname>/maas-api/v1/subscriptions
    ```

    where:

    -   `<gateway-hostname>` specifies the MaaS gateway hostname from step 1.
    -   `<token>` specifies your authentication token from step 2.
    The command returns a list of subscription names.

4.  Preview the impact using dry-run mode.

    ```
    $ curl -sS \
      -X POST https://<gateway-hostname>/maas-api/v1/api-keys/bulk-revoke \
      -H "Authorization: Bearer <token>" \
      -H "Content-Type: application/json" \
      -d '{
        "subscription": "<subscription-name>",
        "dryRun": true
      }'
    ```

    where:

    -   `<gateway-hostname>` specifies the MaaS gateway hostname from step 1.
    -   `<token>` specifies your authentication token from step 2.
    -   `<subscription-name>` specifies the subscription whose API keys should be revoked.
    The response includes the count of keys that would be revoked and a message confirming this is a dry run, allowing you to assess the blast radius before execution.

    ```
    {"revokedCount":3,"message":"Dry run: 3 active key(s) would be revoked for subscription ABC","dryRun":true}
    ```

5.  Review the revoked count to ensure the operation targets the correct subscription.

6.  Execute the bulk revocation operation.

    ```
    $ curl -sS \
      -X POST https://<gateway-hostname>/maas-api/v1/api-keys/bulk-revoke \
      -H "Authorization: Bearer <token>" \
      -H "Content-Type: application/json" \
      -d '{
        "subscription": "<subscription-name>"
      }'
    ```

    where:

    -   `<gateway-hostname>` specifies the MaaS gateway hostname from step 1.
    -   `<token>` specifies your authentication token from step 2.
    -   `<subscription-name>` specifies the subscription whose API keys should be revoked.
    The API returns the count of revoked keys. A structured audit log entry is created with the actor, scope, target subscription, and tenant information.

    ```
    {"revokedCount":3,"message":"Successfully revoked 3 active API key(s) for subscription ABC"}
    ```


## Verification

All active API keys associated with the specified subscription are revoked, regardless of which user created them. Subsequent inference requests using revoked keys are rejected with a 401 or 403 error before reaching the model endpoint.

## Next steps

-   Search for all active keys for the subscription to validate that no keys remain active.

    ```
    $ curl -sS \
        -X POST https://<gateway-hostname>/maas-api/v1/api-keys/search \
        -H "Authorization: Bearer <token>" \
        -H "Content-Type: application/json" \
        -d '{
          "filters": {"subscription": "<subscription-name>", "status": ["active"]}
        }' | jq '.data | length'
    ```

    The command returns 0 if all keys were successfully revoked.

-   Verify that inference requests using the revoked keys are denied.
-   Notify affected users that their API keys for the subscription have been revoked.
