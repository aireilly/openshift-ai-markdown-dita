---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# View API keys {#view-admin-api-keys}

In Red Hat OpenShift AI, you can view and filter all API keys created by users in your organization to monitor key usage and identify keys that might need to be revoked.

## Prerequisites

-   You have access to the OpenShift AI dashboard with administrator privileges.

## Procedure

1.  In the OpenShift AI dashboard, click **Gen AI studio** → **API keys**.

    The **API keys** page displays a table with the following columns:

    -   **Name**: The name assigned to the API key
    -   **Status**: The current state of the key. Possible values: `Active`, `Expired`, `Revoked`.
    -   **Subscription**: The subscription that scopes the key’s access to models
    -   **Owner**: The username of the key owner
    -   **Created**: The date when the key was created
    -   **Last used**: The date when the key was last used to access a model
    -   **Expires**: The expiration date for the key
2.  Optional: Filter the list of API keys:

    -   To filter by status, click the **Status** dropdown and select **Active**, **Expired**, or **Revoked**.
    -   To filter by username, enter a username in the search field.
3.  Optional: Sort the table by clicking any column header.

4.  Optional: If the list contains more keys than fit on one page, use the pagination controls at the bottom of the table to navigate between pages.


## Verification

-   The **API keys** table lists at least one key with a **Status** value of `Active`, `Expired`, or `Revoked`.
-   Each key displays information including owner, subscription, creation date, last used date, and expiration.
