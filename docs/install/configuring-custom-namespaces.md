---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Configure custom namespaces {#configuring-custom-namespaces}

By default, OpenShift AI uses the following predefined namespaces:

## Prerequisites

-   You have access to an OpenShift AI cluster with cluster administrator privileges.
-   You have installed the OpenShift CLI \(`oc`\) as described in the appropriate documentation for your cluster:
    -   [Installing the OpenShift CLI](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/cli_tools/openshift-cli-oc#installing-openshift-cli) for OpenShift Container Platform
    -   [Installing the OpenShift CLI](https://docs.redhat.com/en/documentation/red_hat_openshift_service_on_aws/4/html/cli_tools/openshift-cli-oc#installing-openshift-cli) for Red Hat OpenShift Service on AWS
-   You have not yet installed the Red Hat OpenShift AI Operator.

## About this task

-   `redhat-ods-operator` contains the Red Hat OpenShift AI Operator
-   `redhat-ods-applications` includes the dashboard and other required components of OpenShift AI
-   `rhods-notebooks` is where basic workbenches are deployed by default

If needed, you can define custom namespaces to use instead of the predefined ones before installing OpenShift AI. This flexibility supports environments with naming policies or conventions and allows cluster administrators to control where components such as workbenches are deployed.

Namespaces created by OpenShift AI typically include `openshift` or `redhat` in their name. Do not rename these system namespaces because they are required for OpenShift AI to function properly.

## Procedure

1.  In a terminal window, if you are not already logged in to your OpenShift cluster as a cluster administrator, log in to the OpenShift CLI \(`oc`\) as shown in the following example:

    ```
    oc login <openshift_cluster_url> -u <admin_username> -p <password>
    ```

2.  Optional: To configure a custom operator namespace:

    1.  Create a namespace YAML file named `operator-namespace.yaml`.

        ```YAML
        apiVersion: v1
        kind: Namespace
        metadata:
          name: <operator-namespace>
        ```

        -   Defines the operator namespace.
    2.  Create the namespace in your OpenShift cluster.

        ```
        $ oc create -f operator-namespace.yaml
        ```

        You see output similar to the following:

        ```
        namespace/<operator-namespace> created
        ```

    3.  When you install the Red Hat OpenShift AI Operator, use this namespace instead of `redhat-ods-operator`.

3.  Optional: To configure a custom applications namespace:

    1.  Create a namespace YAML file named `applications-namespace.yaml`.

        ```YAML
        apiVersion: v1
        kind: Namespace
        metadata:
          name: <applications-namespace>
          labels:
            opendatahub.io/application-namespace: 'true'
        ```

        -   `name` - Defines the applications namespace.
        -   `opendatahub.io/application-namespace` - Adds the required label.
    2.  Create the namespace in your OpenShift cluster.

        ```
        $ oc create -f applications-namespace.yaml
        ```

        You see output similar to the following:

        ```
        namespace/<applications-namespace> created
        ```

4.  Optional: To configure a custom workbench namespace:

    1.  Create a namespace YAML file named `workbench-namespace.yaml`.

        ```YAML
        apiVersion: v1
        kind: Namespace
        metadata:
          name: <workbench-namespace>
        ```

        -   Defines the workbench namespace.
    2.  Create the namespace in your OpenShift cluster.

        ```
        $ oc create -f workbench-namespace.yaml
        ```

        You see output similar to the following:

        ```
        namespace/<workbench-namespace> created
        ```

    3.  When you install the Red Hat OpenShift AI components, specify this namespace for the `spec.workbenches.workbenchNamespace` field. You cannot change the default workbench namespace after you have installed the Red Hat OpenShift AI Operator.


## Next steps

-   [Installing the Red Hat OpenShift AI Operator in a connected environment](installing-the-openshift-ai-operator.md)
-   [Installing the Red Hat OpenShift AI Operator in a disconnected environment](installing-the-openshift-ai-operator.md)
