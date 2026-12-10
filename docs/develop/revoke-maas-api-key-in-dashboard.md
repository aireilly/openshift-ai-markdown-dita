---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Revoke an API key in the dashboard {#revoke-maas-api-key-in-dashboard}

In the OpenShift AI dashboard, you can revoke a single API key or all of your API keys.

## Procedure

-   To revoke an individual API key:

    1.  Click **Gen AI studio** → **API keys**.

    2.  On the **API keys** tab, in the row for the API key you want to revoke, click the action menu \(⋮\) and select **Revoke**.

    3.  In the **Revoke API key?** dialog, review the warning that revocation is permanent.

    4.  Enter the API key name to confirm.

    5.  Click **Revoke**.

-   To revoke all your API keys:

    1.  Click **Gen AI studio** → **API keys**.

    2.  On the **API keys** tab, click the action menu \(⋮\) and select **Revoke all my keys**.

    3.  In the dialog, review the warning that revocation is permanent.

    4.  Type your username to confirm the revocation.

    5.  Click **Revoke all keys**.


## Verification

The API key shows a **Revoked** status in the API keys table. The revoked key remains visible in the table but can no longer be used for authentication.

## Next steps

Update any applications that used the revoked key with another authorized key.
