---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Install the Red Hat OpenShift AI Operator by using the CLI {#installing-openshift-ai-operator-using-cli}

The following procedure shows how to use the OpenShift CLI \(`oc`\) to install the Red Hat OpenShift AI Operator on your OpenShift cluster. You must install the Operator before you can install OpenShift AI components on the cluster.

## Prerequisites

-   You have a running OpenShift cluster, version 4.19 or greater, configured with a default storage class that can be dynamically provisioned.
-   You have cluster administrator privileges for your OpenShift cluster.
-   You have installed the OpenShift CLI \(`oc`\) as described in the appropriate documentation for your cluster:
    -   [Installing the OpenShift CLI](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/cli_tools/openshift-cli-oc#installing-openshift-cli) for OpenShift Container Platform
    -   [Installing the OpenShift CLI](https://docs.redhat.com/en/documentation/red_hat_openshift_service_on_aws/4/html/cli_tools/openshift-cli-oc#installing-openshift-cli) for Red Hat OpenShift Service on AWS
-   If you are using custom namespaces, you have created and labeled them as required.

    !!! note
        The example commands in this procedure use the predefined operator namespace. If you are using a custom operator namespace, replace `redhat-ods-operator` with your namespace.


## Procedure

1.  Open a new terminal window.

2.  Follow these steps to log in to your OpenShift cluster as a cluster administrator:

    1.  In the upper-right corner of the OpenShift web console, click your user name and select **Copy login command**.

    2.  After you have logged in, click **Display token**.

    3.  Copy the **Log in with this token** command and paste it in your terminal.

        ```
        $ oc login --token=<token> --server=<openshift_cluster_url>
        ```

3.  Create a namespace for installation of the Operator by performing the following actions:

    !!! note
        If you have already created a custom namespace for the Operator, you can skip this step.

    1.  Create a namespace YAML file named `rhods-operator-namespace.yaml`.

        ```YAML
        apiVersion: v1
        kind: Namespace
        metadata:
          name: redhat-ods-operator
        ```

        -   Defines the operator namespace.
    2.  Create the namespace in your OpenShift cluster.

        ```
        $ oc create -f rhods-operator-namespace.yaml
        ```

        You see output similar to the following:

        ```
        namespace/redhat-ods-operator created
        ```

4.  Create an operator group for installation of the Operator by performing the following actions:

    1.  Create an `OperatorGroup` object custom resource \(CR\) file, for example, `rhods-operator-group.yaml`.

        ```YAML
        apiVersion: operators.coreos.com/v1
        kind: OperatorGroup
        metadata:
          name: rhods-operator
          namespace: redhat-ods-operator
        ```

        -   Defines the operator namespace.
    2.  Create the `OperatorGroup` object in your OpenShift cluster.

        ```
        $ oc create -f rhods-operator-group.yaml
        ```

        You see output similar to the following:

        ```
        operatorgroup.operators.coreos.com/rhods-operator created
        ```

5.  Create a subscription for installation of the Operator by performing the following actions:

    1.  Create a `Subscription` object CR file, for example, `rhods-operator-subscription.yaml`.

        ```YAML
        apiVersion: operators.coreos.com/v1alpha1
        kind: Subscription
        metadata:
          name: rhods-operator
          namespace: redhat-ods-operator
        spec:
          name: rhods-operator
          channel: <channel>
          source: <catalog_source>
          sourceNamespace: openshift-marketplace
          startingCSV: rhods-operator.x.y.z
        ```

        -   `namespace` - Defines the operator namespace.
        -   `channel` - Sets the update channel. You must specify a value of `fast`, `fast-x.y`, `stable`, `stable-x.y``eus-x.y`, or `alpha`. For more information, see the update channel documentation for [connected environments](understanding-update-channels.md) or [disconnected environments](understanding-update-channels.md).
        -   `catalog_source` - Specifies the catalog source identified in the Operator installation considerations for your environment.
        -   `startingCSV` - Optional: Sets the operator version. If you do not specify a value, the subscription defaults to the latest operator version. For more information, see the [Red Hat OpenShift AI Life Cycle](https://access.redhat.com/support/policy/updates/rhoai-sm/lifecycle) Knowledgebase article.
    2.  Create the `Subscription` object in your OpenShift cluster to install the Operator.

        ```
        $ oc create -f rhods-operator-subscription.yaml
        ```

        You see output similar to the following:

        ```
        subscription.operators.coreos.com/rhods-operator created
        ```


## Verification

-   In the OpenShift web console, confirm that the Red Hat OpenShift AI Operator shows one of the following statuses:
    -   **Installing** - installation is in progress; wait for this to change to **Succeeded**. This might take several minutes.
    -   **Succeeded** - installation is successful.

        The navigation path depends on your OpenShift version:

        -   On OpenShift 4.20 and later, click **Ecosystem** → **Installed Operators**.
        -   On OpenShift 4.19, click **Operators** → **Installed Operators**.

## Next steps

-   [Installing and managing Red Hat OpenShift AI components in a connected environment](installing-and-managing-openshift-ai-components.md)
-   [Installing and managing Red Hat OpenShift AI components in a disconnected environment](installing-and-managing-openshift-ai-components.md)

## Additional resources

-   [Adding users to OpenShift AI user groups](../configure/adding-users-to-user-groups.md)
-   [Adding Operators to a cluster](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/operators/administrator-tasks#olm-adding-operators-to-a-cluster)
