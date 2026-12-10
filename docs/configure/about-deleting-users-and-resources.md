---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Remove user access and clean up resources {#about-deleting-users-and-resources}

If you have administrator access to OpenShift, you can revoke a user’s access to workbenches and delete the user’s resources from Red Hat OpenShift AI. Before you delete a user from OpenShift AI, it is good practice to back up the data on your persistent volume claims \(PVCs\).

Deleting a user and the user’s resources involves the following tasks:

-   Stop workbenches owned by the user.
-   Revoke user access to workbenches.
-   Remove the user from the allowed group in your OpenShift identity provider.
-   After you delete a user, delete their associated configuration files from OpenShift.
