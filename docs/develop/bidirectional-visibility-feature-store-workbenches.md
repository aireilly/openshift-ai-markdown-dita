---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Bidirectional visibility between Feature Store and workbench views {#bidirectional-visibility-feature-store-workbenches}

You can view and navigate connections between Feature Store instances and workbenches from both directions in the OpenShift AI dashboard.

**Connected feature stores section in the workbench creation and edit dialog**

If an administrator has enabled your access to Feature Store instances, the **Connected feature stores** section appears when you create or edit a workbench. This section displays the following information for each connected instance:

-   **Instance name**: The name of the Feature Store instance.
-   **Namespace**: The namespace where the Feature Store instance is deployed.
-   **Permission level**: Your access level for the instance. For details about the available permission types, see *Feast permissions* in the Additional resources section.

If your workbench is connected to multiple Feature Store instances, each connection appears as a separate entry in the card. You can click a Feature Store instance name to navigate directly to that Feature Store’s details page.

**View Connected Workbenches section on the Feature Store details page**

When you open the details page for a Feature Store project, the **View Connected Workbenches** section lists all workbenches that consume that project. The following columns are displayed for each workbench:

-   **Workbench name**: The name of the connected workbench.
-   **Project**: The project where the workbench is created or that the user is authorized to access.
-   **Permissions**: The permissions that users have on the project to consume features or push features.

You can filter or search by workbench name, authorized project name, or permission to find specific connections. Click a workbench name to navigate directly to that workbench’s details page.

**View Associated Workbenches button on resource detail pages**

On the detail pages for individual Feature Store resources, such as Entities, Feature Views, and Feature Services, you can click the **View Associated Workbenches** button in the page header. This button shows both consumable authorized projects and consumed workbenches.

## Additional resources

-   [Feast permissions](https://docs.feast.dev/getting-started/concepts/permission)
