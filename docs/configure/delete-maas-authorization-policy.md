---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Delete a Models-as-a-Service authorization policy {#delete-maas-authorization-policy}

In Red Hat OpenShift AI, you can delete Models-as-a-Service \(MaaS\) authorization policies to revoke API gateway access for groups included in the policy. If another authorization policy grants the same groups access to the same models, those groups retain access through the remaining policy.

## Prerequisites

-   You have access to the OpenShift AI dashboard with administrator privileges.
-   At least one `MaaSAuthPolicy` resource exists.

## Procedure

1.  In the OpenShift AI dashboard, click **Settings** → **MaaS governance** and click the **Authorization policies** tab.

2.  In the row for the authorization policy you want to delete, click the action menu \(⋮\), and then select **Delete**.

3.  In the **Delete policy** dialog, enter the authorization policy name to confirm deletion.

4.  Click **Delete**.

    !!! important
        Deleting an authorization policy revokes API gateway access for all groups in that policy. Users and applications using models covered by this policy receive 403 Forbidden errors even if they have a valid subscription.

        If you delete an authorization policy that was automatically created with a subscription, the subscription remains active and continues to enforce token limits. API gateway access requires a new authorization policy.

        When removing a user from a group, you must manually revoke all associated API keys to immediately revoke access. Consider setting up automation to revoke API keys when users are removed from groups.


## Verification

-   The deleted authorization policy no longer appears in the Authorization policies table.
-   Confirm the `MaaSAuthPolicy` resource was deleted:

    ```terminal
    $ oc get maasauthpolicy <policy-name> -n models-as-a-service
    ```

    Expected output:

    ```terminal
    Error from server (NotFound): maasauthpolicies.maas.opendatahub.io "<policy-name>" not found
    ```


## Next steps

-   [Create an authorization policy](create-maas-authorization-policy.md)
