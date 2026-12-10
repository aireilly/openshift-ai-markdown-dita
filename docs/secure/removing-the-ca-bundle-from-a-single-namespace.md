---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Remove a CA bundle from a single namespace {#removing-the-ca-bundle-from-a-single-namespace}

You can remove a custom Certificate Authority \(CA\) bundle from individual namespaces in OpenShift AI. This process disables the creation of the `odh-trusted-ca-bundle` config map for the specified namespace only.

## Prerequisites

-   You have cluster administrator privileges for your OpenShift cluster.
-   You have installed the OpenShift CLI \(`oc`\) as described in the appropriate documentation for your cluster:
    -   [Installing the OpenShift CLI](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/cli_tools/openshift-cli-oc#installing-openshift-cli) for OpenShift Container Platform
    -   [Installing the OpenShift CLI](https://docs.redhat.com/en/documentation/red_hat_openshift_service_on_aws/4/html/cli_tools/openshift-cli-oc#installing-openshift-cli) for Red Hat OpenShift Service on AWS

## About this task

To remove a CA bundle from all namespaces, see [Removing the CA bundle from all namespaces](removing-the-ca-bundle-from-all-namespaces.md) \(OpenShift AI Self-Managed\) or [Removing the CA bundle from all namespaces](removing-the-ca-bundle-from-all-namespaces.md) \(OpenShift AI Self-Managed in a disconnected environment\).

## Procedure

-   Run the following command to remove a CA bundle from a namespace. In the following command, *example-namespace* is the non-reserved namespace.

    ```
    $ oc annotate ns example-namespace security.opendatahub.io/inject-trusted-ca-bundle=false
    ```


## Verification

-   Run the following command to verify that the CA bundle has been removed from the namespace. In the following command, *example-namespace* is the non-reserved namespace.

    ```
    $ oc get configmap odh-trusted-ca-bundle -n example-namespace
    ```

    The command should return `configmaps "odh-trusted-ca-bundle" not found`.

-   To restore the `odh-trusted-ca-bundle` config map in the namespace, remove the annotation. The Operator recreates the config map. In the following command, *example-namespace* is the non-reserved namespace.

    ```
    $ oc annotate ns example-namespace security.opendatahub.io/inject-trusted-ca-bundle-
    
    $ oc get configmap odh-trusted-ca-bundle -n example-namespace
    ```

    The `oc get` command shows the recreated config map.
