---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Revoke user API keys {#revoke-admin-api-key}

As an administrator, you can revoke individual Models-as-a-Service \(MaaS\) API keys, or all the keys belonging to a specific user.

## Prerequisites

-   You have administrator privileges for OpenShift AI.
-   You have access to the OpenShift AI dashboard with administrator privileges.
-   At least one API key exists.

## About this task

!!! important
    API keys retain a snapshot of user group memberships from when the key was created. If a user is removed from a group, their existing API keys continue to grant access until you revoke them. To immediately revoke access after a group change, revoke the API keys for that user.

## Procedure

-   To revoke an individual API key:

    1.  In the OpenShift AI dashboard, click **Gen AI studio** → **API keys**.

    2.  In the row for the API key you want to revoke, click the action menu \(⋮\) and select **Revoke**.

    3.  In the **Revoke API key?** dialog, enter the API key name to confirm revocation.

    4.  Click **Revoke**.

-   To revoke all API keys for a single user:

    1.  In the OpenShift AI dashboard, click **Gen AI studio** → **API keys**.

    2.  Click the action menu \(⋮\) in the table header and select **Revoke user API keys**.

    3.  In the **Revoke user API keys** dialog, enter the username in the **Username** field.

    4.  Click the search icon to display the keys for that user.

    5.  Click **Revoke all keys** to revoke all API keys for the user.


## Verification

-   Verify that the revoked API key or keys display a **Revoked** status in the API keys table.
-   Verify that the revoked API key cannot make API calls:

    ```terminal
    $ curl -H "Authorization: Bearer <revoked-api-key>" \
      https://<maas-gateway-url>/maas-api/v1/models
    ```

    Expected output: `401 Unauthorized` error indicating the key is no longer valid.
