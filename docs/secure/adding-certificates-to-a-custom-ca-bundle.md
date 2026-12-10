---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Establish component-specific trust for a certificate {#adding-certificates-to-a-custom-ca-bundle}

You can add self-signed certificates to a custom CA bundle that is separate from the OpenShift cluster-wide bundle.

## Prerequisites

-   You have created a self-signed certificate and saved the certificate to a file. For example, you have created a certificate using OpenSSL and saved it to a file named `example-ca.crt`.
-   You have cluster administrator access for the OpenShift cluster where Red Hat OpenShift AI is installed.
-   You have installed the OpenShift CLI \(`oc`\) as described in the appropriate documentation for your cluster:
    -   [Installing the OpenShift CLI](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/cli_tools/openshift-cli-oc#installing-openshift-cli) for OpenShift Container Platform
    -   [Installing the OpenShift CLI](https://docs.redhat.com/en/documentation/red_hat_openshift_service_on_aws/4/html/cli_tools/openshift-cli-oc#installing-openshift-cli) for Red Hat OpenShift Service on AWS

## About this task

This method is ideal for scenarios where components need access to external resources that require a self-signed certificate. For example, you might need to add self-signed certificates to grant AI pipelines access to S3-compatible object storage.

## Procedure

1.  Log in to OpenShift.

2.  Go to the **Installed Operators** page. The navigation path depends on your OpenShift version:

    -   On OpenShift 4.20 and later, click **Ecosystem** → **Installed Operators**.
    -   On OpenShift 4.19, click **Operators** → **Installed Operators**.
3.  Click the **DSC Initialization** tab.

4.  Click the **default-dsci** object.

5.  Click the **YAML** tab.

6.  In the `spec.trustedCABundle` section, add the custom certificate to the `customCABundle` field, as shown in the following example:

    ```
    spec:
      trustedCABundle:
        managementState: Managed
        customCABundle: |
          -----BEGIN CERTIFICATE-----
          examplebundle123
          -----END CERTIFICATE-----
    ```

7.  Click **Save**.

    The Red Hat OpenShift AI Operator automatically updates the ConfigMap to reflect any changes made to the `customCABundle` field. It adds the `odh-ca-bundle.crt` file containing the certificates to the `odh-trusted-ca-bundle` ConfigMap, as shown in the following example:

    ```
    apiVersion: v1
    kind: ConfigMap
    metadata:
      labels:
        app.kubernetes.io/part-of: opendatahub-operator
        config.openshift.io/inject-trusted-cabundle: 'true'
      name: odh-trusted-ca-bundle
    data:
      ca-bundle.crt: |
        <BUNDLE OF CLUSTER-WIDE CERTIFICATES>
      odh-ca-bundle.crt: |
        <BUNDLE OF CUSTOM CERTIFICATES>
    ```


## Verification

Run the following command to verify that a non-reserved namespace contains the `odh-trusted-ca-bundle` ConfigMap and that the ConfigMap contains your `customCABundle` value. In the following command, *example-namespace* is the non-reserved namespace and *examplebundle123* is the `customCABundle` value.

```
oc get configmap odh-trusted-ca-bundle -n example-namespace -o yaml | grep examplebundle123
```
