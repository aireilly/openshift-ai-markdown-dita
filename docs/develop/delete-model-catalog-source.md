---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Delete a model catalog source {#delete-model-catalog-source}

You can delete a previously added catalog source to remove all of its models from the model catalog.

## Prerequisites

-   You have logged in to the OpenShift AI dashboard as an administrator.
-   You have added a model catalog source.

## About this task

!!! note
    You cannot delete the default catalog sources.

## Procedure

1.  In the OpenShift AI dashboard, click **Settings** → **Model resources and operations** → **Model catalog settings**.

2.  In the list of sources, find the source that you want to delete.

3.  Click the action menu \(⋮\) for the catalog source, and then click **Delete**.

4.  In the **Delete a source** dialog, enter the source name to confirm the deletion.

5.  Click **Delete** to confirm the deletion.


## Verification

1.  On the **Model catalog settings** page, verify that the deleted catalog source no longer displays in the list.
2.  Click **AI hub** → **Models** → **Catalog**.
3.  Verify that models from the deleted catalog source are no longer available in the catalog.
