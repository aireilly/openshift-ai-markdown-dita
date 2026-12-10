---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Delete a playground from your project {#deleting-a-playground-from-your-project}

You can delete a playground instance from a project. This removes instance for all users who have access to that project.

## Prerequisites

-   You have configured a playground for your project.

## Procedure

1.  From the OpenShift AI dashboard, click **Gen AI studio** → **Playground**.

2.  Select the project containing your model deployment from the **Project** drop-down list.

3.  In the upper-right corner of your playground, click the action menu \(⋮\) and select **Delete playground**.

    !!! note
        This action deletes the playground for **every user** in the project. Deleting a playground also removes all auto-provisioned pgvector resources, including the persistent volume containing your document embeddings. This data cannot be recovered.

4.  Confirm the deletion.


## Verification

-   Confirm that the playground is deleted from the project.
-   In the **Gen AI studio** → **AI asset endpoints** page, models no longer show the **Try in playground** button and instead show the **Add to playground** button.
