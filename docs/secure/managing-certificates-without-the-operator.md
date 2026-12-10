---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Independently manage trusted CA bundles {#managing-certificates-without-the-operator}

By default, the Red Hat OpenShift AI Operator manages the `odh-trusted-ca-bundle` config map, which contains the trusted CA bundle and is applied to all non-reserved namespaces in the cluster. The Operator automatically updates this config map whenever changes are made to the CA bundle.

## Prerequisites

-   You have cluster administrator privileges for your OpenShift cluster.
-   You have installed the OpenShift CLI \(`oc`\) as described in the appropriate documentation for your cluster:
    -   [Installing the OpenShift CLI](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/cli_tools/openshift-cli-oc#installing-openshift-cli) for OpenShift.
    -   [Installing the OpenShift CLI](https://docs.redhat.com/en/documentation/red_hat_openshift_service_on_aws/4/html/cli_tools/openshift-cli-oc#installing-openshift-cli) for Red Hat OpenShift Service on AWS.

## About this task

If your organization prefers to manage trusted CA bundles independently, for example, by using Ansible automation, you can disable this default behavior to prevent automatic updates by the Red Hat OpenShift AI Operator.

## Procedure

1.  In the OpenShift web console, go to the **Installed Operators** page. The navigation path depends on your OpenShift version:

    -   On OpenShift 4.20 and later, click **Ecosystem** → **Installed Operators**.
    -   On OpenShift 4.19, click **Operators** → **Installed Operators**.
2.  Click the **Red Hat OpenShift AI Operator**.

3.  Click the **DSC Initialization** tab.

4.  Click the **default-dsci** object.

5.  Click the **YAML** tab.

6.  In the `spec` section, change the value of the `managementState` field for `trustedCABundle` to `Unmanaged`, as shown:

    ```
    spec:
      trustedCABundle:
        managementState: Unmanaged
    ```

7.  Click **Save**.

    Changing the `managementState` from `Managed` to `Unmanaged` prevents automatic updates when the `customCABundle` field is modified, but does not remove the `odh-trusted-ca-bundle` config map.


## Verification

-   In the `spec` section, set the `customCABundle` field to a test value \(for example, `example123`\), and then click **Save**:

    ```
    spec:
      trustedCABundle:
        managementState: Unmanaged
        customCABundle: example123
    ```

-   Confirm that your test value is not propagated while the trusted CA bundle is `Unmanaged`. Display the `odh-ca-bundle.crt` key of the `odh-trusted-ca-bundle` config map in any non-reserved namespace, and confirm that it does not contain the test value:

    ```
    $ oc get configmap odh-trusted-ca-bundle -n <namespace> -o jsonpath='{.data.odh-ca-bundle\.crt}'
    ```

    Because the trusted CA bundle is `Unmanaged`, the Operator does not reconcile the bundle, so the output does not include the test value.
