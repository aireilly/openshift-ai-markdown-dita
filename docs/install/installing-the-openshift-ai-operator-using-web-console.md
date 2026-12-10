---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Install the Red Hat OpenShift AI Operator by using the web console {#installing-openshift-ai-operator-using-web-console}

The following procedure shows how to use the OpenShift web console to install the Red Hat OpenShift AI Operator on your cluster. You must install the Operator before you can install OpenShift AI components on the cluster.

## Prerequisites

-   You have a running OpenShift cluster, version 4.19 or greater, configured with a default storage class that can be dynamically provisioned.
-   You have cluster administrator privileges for your OpenShift cluster.
-   If you are using custom namespaces, you have created and labeled them as required.

## Procedure

1.  Log in to the OpenShift web console as a cluster administrator.

2.  In the web console, click **Operators** → **OperatorHub**.

3.  On the **OperatorHub** page, locate the Red Hat OpenShift AI Operator by scrolling through the available Operators or by typing *Red Hat OpenShift AI* into the **Filter by keyword** box.

4.  Click the **Red Hat OpenShift AI** tile. The **Red Hat OpenShift AI** information pane opens.

5.  Select a **Channel**. For information about subscription update channels, see the update channel documentation for [connected environments](understanding-update-channels.md) or [disconnected environments](understanding-update-channels.md).

6.  Select a **Version**.

7.  Click **Install**. The **Install Operator** page opens.

8.  Review or change the selected channel and version as needed.

9.  For **Installation mode**, note that the only available value is **All namespaces on the cluster \(default\)**. This installation mode makes the Operator available to all namespaces in the cluster.

10. For **Installed Namespace**, choose one of the following options:

    -   To use the predefined operator namespace, select the **Operator recommended Namespace: redhat-ods-operator** option.
    -   To use the custom operator namespace that you created, select the **Select a Namespace** option, and then select the namespace from the drop-down list.
11. For **Update approval**, select one of the following update strategies:

    -   **Automatic**: Operator Lifecycle Manager \(OLM\) automatically approves updates that are available from your configured catalog source.
    -   **Manual**: A cluster administrator must approve any new updates before installation begins.

        !!! important
            By default, the Red Hat OpenShift AI Operator follows a sequential update process. This means that if there are several versions between the current version and the target version, Operator Lifecycle Manager \(OLM\) upgrades the Operator to each of the intermediate versions before it upgrades it to the final, target version.

            If you configure automatic upgrades, OLM automatically upgrades the Operator to the *latest* available version. If you configure manual upgrades, a cluster administrator must manually approve each sequential update between the current version and the final, target version.

            For information about supported versions, see the [Red Hat OpenShift AI Life Cycle](https://access.redhat.com/support/policy/updates/rhoai-sm/lifecycle) Knowledgebase article.

12. Click **Install**.

    The **Installing Operators** pane appears. When the installation finishes, a checkmark appears next to the Operator name.


## Verification

-   In the OpenShift web console, click **Operators** → **Installed Operators** and confirm that the Red Hat OpenShift AI Operator shows one of the following statuses:
    -   **Installing** - installation is in progress; wait for this to change to **Succeeded**. This might take several minutes.
    -   **Succeeded** - installation is successful.

## Next steps

-   [Installing and managing Red Hat OpenShift AI components in a connected environment](installing-and-managing-openshift-ai-components.md)
-   [Installing and managing Red Hat OpenShift AI components in a disconnected environment](installing-and-managing-openshift-ai-components.md)

## Additional resources

-   [Adding users to OpenShift AI user groups](../configure/adding-users-to-user-groups.md)
-   [Adding Operators to a cluster](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/operators/administrator-tasks#olm-adding-operators-to-a-cluster)
