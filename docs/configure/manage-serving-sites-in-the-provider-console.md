---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Manage sites in the provider console {#manage-serving-sites-in-the-provider-console}

Review enrolled sites, cluster status, and map position in the provider console, and understand which cluster changes the console accepts.

## Site list and map {#cluster_list_and_map .section}

Enrolled sites appear in the cluster list and on the map. The list identifies approximate locations, clusters that share a map pin, and clusters without a map position. The site name and exact coordinates come from location annotations in Red Hat Advanced Cluster Management.

When coordinates are missing, the console can use the cloud region as an approximate map position. If coordinates are invalid, the console reports the problem and does not fall back to the cloud region.

## Site status and GPU counts {#cluster_status_and_gpu_counts .section}

Select a site to review the status reported by the hub and its GPU counts. GPU counts do not include Multi-Instance GPU \(MIG\) slices. Site information can be incomplete when the administrator lacks the required cluster permissions.

## Add and remove sites {#add_and_remove_clusters .section}

You can add an enrollable cluster or remove a cluster that is no longer required. The console warns when you add a cluster without location information. After you save a change, the console follows the hub's provisioning or removal state, so changes can take time to appear.

You can update a site's location label. A site's role is fixed when the site joins the grid: the console reports the role a site holds and can fill in a role that has not been recorded, but it does not change a role that is already set. Decide the role before you enroll the site. For what each role provides and requires, see Sites and stable model endpoints in Related information.

Before you remove a site, confirm that no subscription depends on it as the entry point and that no model placement depends on it as a serving site. If a site has to take a different role, plan the change as a replacement site: enroll the new site, move the work to it, then drain and remove the old one.

!!! note
    A site role is not the same as an enrolled `GridSite`. Adding a cluster here registers it for placement; enrolling it in the grid is a separate step. See Enroll a site into the grid.

## Map coordinates {#map_coordinates .section}

To correct map coordinates, update the Red Hat Advanced Cluster Management location annotations by using an approved cluster-management method. The console does not provide a coordinate editor. The annotations are `ai-grid/site-name`, `ai-grid/latitude`, and `ai-grid/longitude`.

## Additional resources

-   [Enroll a site into the grid](publish-serving-sites-as-ai-grid-providers.md)
-   [Sites and stable model endpoints](connect-serving-sites-to-a-stable-model-endpoint.md)
-   [Technology Preview Features Support Scope](https://access.redhat.com/support/offerings/techpreview/)
