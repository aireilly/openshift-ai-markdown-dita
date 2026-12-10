---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# View your API key list {#view-user-api-keys}

In Red Hat OpenShift AI, you can view a list of your Models-as-a-Service \(MaaS\) API keys in the OpenShift AI dashboard. The list shows the status, subscription, created date, last-used date, and expiration date for each key.

## Prerequisites

-   You are logged in to the OpenShift AI dashboard.
-   Your administrator has enabled Models-as-a-Service and assigned you to a subscription.

## About this task

!!! note
    The API key list displays metadata about your keys \(name, status, subscription, dates\) but does not show the key values themselves. The plaintext key value is displayed only when you create the key and cannot be retrieved later. For more information, see [Create an API key](create-user-api-key.md).

## Procedure

1.  In the OpenShift AI dashboard, click **Gen AI studio** → **API keys**.

2.  On the **API keys** tab, view the table with the following columns:

    -   **Name**: The name assigned to the API key
    -   **Status**: The current state of the key. Possible values: `Active`, `Expired`, `Revoked`.
    -   **Subscription**: The subscription associated with the key
    -   **Created**: The date when the key was created
    -   **Last used**: The date when the key was last used to access a model
    -   **Expires**: The expiration date for the key
3.  Optional: Filter the list of API keys by status using the **Status** dropdown and selecting `Active`, `Expired`, or `Revoked`.

4.  Optional: Sort the table by clicking any column header.

5.  Optional: To revoke a key, click the action menu \(⋮\) in the row for that key and select **Revoke**.


## Verification

-   On the **API keys** tab, verify that the table displays your API keys with columns for name, status, subscription, created date, last-used date, and expiration date.
-   If you applied status filters, verify that the table shows only API keys matching the selected status.
