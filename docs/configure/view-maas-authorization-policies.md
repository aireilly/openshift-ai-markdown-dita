---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# View authorization policies {#view-maas-authorization-policies}

In Red Hat OpenShift AI, you can view all Models-as-a-Service \(MaaS\) authorization policies on the **MaaS governance** page to see which user groups can access specific model endpoints.

## Prerequisites

-   You have access to the OpenShift AI dashboard with administrator privileges.
-   At least one MaaS authorization policy exists.

## Procedure

1.  In the OpenShift AI dashboard, click **Settings** → **MaaS governance**.

2.  Click the **Authorization policies** tab.

    The authorization policies table displays with the following columns:

    Authorization policy
    :   The name of the authorization policy. Policies created automatically from subscriptions include the subscription name in the policy name.

    Status
    :   The current status of the policy. Possible values: `Active`, `Failed`, `Unknown`.

    Groups
    :   The number of OpenShift user groups authorized by this policy. Click the count to expand the row and view individual group names.

    Models
    :   The number of model endpoints included in this policy. Click the count to expand the row and view individual model names.

3.  Optional: Filter the list of authorization policies:

    -   To filter by keyword, click the **Keyword** dropdown and select a filter option.
    -   To search by name or description, enter text in the search field.
4.  Optional: Sort the table by clicking any column header.

5.  To view details of a specific authorization policy, click the authorization policy name.

6.  On the details page, review the policy name, description, status, resource name, creation date, authorized groups, and included models along with the namespace each model is deployed in.


## Verification

-   The authorization policies table displays all policies with their current status.
-   When you click a policy name, the groups and models configuration is displayed.
