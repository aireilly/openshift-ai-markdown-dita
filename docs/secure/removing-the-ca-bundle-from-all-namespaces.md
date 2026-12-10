---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Remove a CA bundle from all namespaces {#removing-the-ca-bundle-from-all-namespaces}

You can remove a Certificate Authority \(CA\) bundle from all non-reserved namespaces in OpenShift AI. This process changes the default configuration and disables the creation of the `odh-trusted-ca-bundle` config map, as described in [Working with certificates](configure-certificate-trust.md) \(OpenShift AI Self-Managed\) or [Working with certificates](configure-certificate-trust.md) \(OpenShift AI Self-Managed in a disconnected environment\).

## Prerequisites

-   You have cluster administrator privileges for your OpenShift cluster.
-   You have installed the OpenShift CLI \(`oc`\) as described in the appropriate documentation for your cluster:
    -   [Installing the OpenShift CLI](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/cli_tools/openshift-cli-oc#installing-openshift-cli) for OpenShift Container Platform.
    -   [Installing the OpenShift CLI](https://docs.redhat.com/en/documentation/red_hat_openshift_service_on_aws/4/html/cli_tools/openshift-cli-oc#installing-openshift-cli) for Red Hat OpenShift Service on AWS.

## About this task

!!! note
    The `odh-trusted-ca-bundle` config maps are only deleted from namespaces when you set the `managementState` of `trustedCABundle` to `Removed`; deleting the DSC Initialization does not delete the config maps.

To remove a CA bundle from a single namespace only, see [Removing the CA bundle from a single namespace](removing-the-ca-bundle-from-a-single-namespace.md) \(OpenShift AI Self-Managed\) or [Removing the CA bundle from a single namespace](removing-the-ca-bundle-from-a-single-namespace.md) \(OpenShift AI Self-Managed in a disconnected environment\).

## Procedure

1.  Log in to the OpenShift web console as a cluster administrator.

2.  Go to the **Installed Operators** page. The navigation path depends on your OpenShift version:

    -   On OpenShift 4.20 and later, click **Ecosystem** → **Installed Operators**.
    -   On OpenShift 4.19, click **Operators** → **Installed Operators**.
3.  Click the **Red Hat OpenShift AI** Operator.

4.  Click the **DSC Initialization** tab.

5.  Click the **default-dsci** object.

6.  Click the **YAML** tab.

7.  In the `spec` section, change the value of the `managementState` field for `trustedCABundle` to `Removed`:

    ```
    spec:
      trustedCABundle:
        managementState: Removed
    ```

8.  Click **Save**.


## Verification

-   Run the following command to verify that the `odh-trusted-ca-bundle` config map has been removed from all namespaces:

    ```
    $ oc get configmaps --all-namespaces | grep odh-trusted-ca-bundle
    ```

    The command should not return any config maps.

-   Confirm that the Operator does not create the `odh-trusted-ca-bundle` config map in new namespaces while `managementState` is `Removed`. Create a test namespace, and then check for the config map:

    ```
    $ oc create namespace <test-namespace>
    
    $ oc get configmap odh-trusted-ca-bundle -n <test-namespace>
    ```

    The `oc get` command reports that the config map is not found, which confirms that the Operator no longer injects the bundle.

-   Delete the test namespace when you finish:

    ```
    $ oc delete namespace <test-namespace>
    ```
