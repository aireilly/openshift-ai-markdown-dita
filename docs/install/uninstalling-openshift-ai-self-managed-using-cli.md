---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Uninstall OpenShift AI by using the CLI {#uninstalling-openshift-ai-self-managed-using-cli}

The following procedure shows how to use the OpenShift CLI \(`oc`\) to uninstall the Red Hat OpenShift AI Operator and any OpenShift AI components installed and managed by the Operator.

## Prerequisites

-   You have cluster administrator privileges for your OpenShift cluster.
-   You have installed the OpenShift CLI \(`oc`\) as described in the appropriate documentation for your cluster:
    -   [Installing the OpenShift CLI](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/cli_tools/openshift-cli-oc#installing-openshift-cli) for OpenShift Container Platform
    -   [Installing the OpenShift CLI](https://docs.redhat.com/en/documentation/red_hat_openshift_service_on_aws/4/html/cli_tools/openshift-cli-oc#installing-openshift-cli) for Red Hat OpenShift Service on AWS
-   You have backed up the persistent disks or volumes used by your persistent volume claims \(PVCs\).

## Procedure

1.  Open a new terminal window.

2.  Log in to your OpenShift cluster as a cluster administrator, as shown in the following example:

    ```
    $ oc login <openshift_cluster_url> -u system:admin
    ```

3.  Create a `ConfigMap` object for deletion of the Red Hat OpenShift AI Operator.

    ```bash
    $ oc create configmap delete-self-managed-odh -n redhat-ods-operator
    ```

4.  To delete the `rhods-operator`, set the `addon-managed-odh-delete` label to `true`.

    ```bash
    $ oc label configmap/delete-self-managed-odh api.openshift.com/addon-managed-odh-delete=true -n redhat-ods-operator
    ```

5.  When all objects associated with the Operator are removed, delete the `redhat-ods-operator` project.

    1.  Set an environment variable for the `redhat-ods-applications` project.

        ```bash
        $ PROJECT_NAME=redhat-ods-applications
        ```

    2.  Wait until the `redhat-ods-applications` project has been deleted.

        ```bash
        while oc get project $PROJECT_NAME &> /dev/null; do
          echo "The $PROJECT_NAME project still exists"
          sleep 1
        done
        echo "The $PROJECT_NAME project no longer exists"
        ```

        When the `redhat-ods-applications` project has been deleted, you see the following output.

        ```bash
        The redhat-ods-applications project no longer exists
        ```

    3.  When the `redhat-ods-applications` project has been deleted, delete the `redhat-ods-operator` project.

        ```bash
        $ oc delete namespace redhat-ods-operator
        ```


## Verification

1.  Confirm that the `rhods-operator` subscription no longer exists.

    ```bash
    $ oc get subscriptions --all-namespaces | grep rhods-operator
    ```

2.  Confirm that the following projects no longer exist.
    -   `redhat-ods-applications`
    -   `redhat-ods-monitoring`
    -   `redhat-ods-operator`
    -   `rhods-notebooks`

        ```bash
        $ oc get namespaces | grep -e redhat-ods* -e rhods*
        ```

        The `rhods-notebooks` project existed only if you installed the workbenches component of OpenShift AI. See the component management instructions for [connected environments](updating-installation-status-of-openshift-ai-components-using-web-console.md) or [disconnected environments](installing-and-managing-openshift-ai-components.md).
