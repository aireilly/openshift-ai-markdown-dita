---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Edit a subscription {#editing-maas-subscription}

In Red Hat OpenShift AI, you can edit a Models-as-a-Service \(MaaS\) subscription to add or remove models, change token limits, or update group assignments. Changes modify the `MaaSSubscription` custom resource.

## Prerequisites

-   You are logged in to the OpenShift AI dashboard.
-   You have administrator access to the OpenShift AI dashboard.
-   At least one MaaS subscription exists.

!!! important
    Editing a `MaaSSubscription` resource takes effect when you save the changes:

    -   Changing token limits affects all users in the subscription groups.
    -   Adding or removing groups grants or revokes subscription quota for those groups.
    -   Adding or removing models changes which models are available to users in the subscription groups.

## Procedure

1.  In the OpenShift AI dashboard, click **Settings** → **MaaS governance**.

2.  Locate the subscription you want to modify and click its name.

3.  Click the action menu \(⋮\), and then select **Edit**.

4.  Modify the subscription properties:

    1.  Update the name or description if needed.

    2.  Adjust the priority level.

    3.  Add or remove groups.

    4.  Add or remove models by clicking **Add models** or using the action menu \(⋮\) next to each model.

    5.  Modify token limits for existing models by clicking **Add token limit** or editing existing limits.

        !!! important
            The `metadata.name` of the `MaaSSubscription` custom resource cannot be changed after creation. If you need a different resource name, delete the subscription and create a new one.

5.  Click **Save**.

    !!! important
        If you created a matching authorization policy when you created this subscription, changes to the subscription such as adding or removing groups or models require manual updates to the authorization policy. After modifying a subscription, manually update the corresponding authorization policy to keep them synchronized.


## Verification

-   In the OpenShift AI dashboard, navigate to **Settings** → **MaaS governance**.
-   Verify that the subscription shows the updated configuration.
-   Optional: Check the `MaaSSubscription` custom resource to confirm the changes:

    ```terminal
    $ oc get maassubscription <subscription-name> -n models-as-a-service -o yaml
    ```
