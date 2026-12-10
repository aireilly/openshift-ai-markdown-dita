---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Delete a subscription {#deleting-maas-subscription}

In Red Hat OpenShift AI, you can delete a Models-as-a-Service \(MaaS\) subscription to revoke quota for specific user groups. Deleting a subscription removes the quota limits for all groups included in that subscription.

## Prerequisites

-   You have access to the OpenShift AI dashboard with administrator privileges.
-   You have created at least one MaaS subscription.

Deleting a subscription revokes quota for all groups included in that subscription. Make sure that affected users have access to models through other subscriptions before deletion to avoid service disruption.

## Procedure

1.  In the OpenShift AI dashboard, click **Settings** → **MaaS governance**.

2.  Locate the subscription you want to delete and click its name.

3.  Click the action menu \(⋮\), and then select **Delete**.

4.  In the **Delete subscription** dialog, review the impact of deletion:

    -   Users in groups assigned to this subscription lose access to the included models.
    -   All API keys bound to this subscription are invalidated.
    -   Authorization policies are not deleted automatically. After deletion, review and update any authorization policies that referenced this subscription’s groups or models.
5.  To confirm, type the subscription name and click **Delete**.


## Verification

-   In the OpenShift AI dashboard, navigate to **Settings** → **MaaS governance**.
-   Verify that the deleted subscription no longer appears in the list.
-   Verify that a previously valid API key associated with the deleted subscription is rejected. Keys associated with unrelated subscriptions are not included in the invalidation.
-   Optional: List the remaining subscriptions to confirm the expected state:

    ```terminal
    $ oc get maassubscription -n models-as-a-service
    ```


## Next steps

-   [View authorization policies](view-maas-authorization-policies.md) to review and update policies that referenced groups or models in the deleted subscription.
