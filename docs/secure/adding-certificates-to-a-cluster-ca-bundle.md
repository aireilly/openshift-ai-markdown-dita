---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Establish cluster-wide trust for a certificate {#adding-certificates-to-a-cluster-ca-bundle}

You can add a self-signed certificate to a cluster-wide Certificate Authority \(CA\) bundle \(`ca-bundle.crt`\).

## Prerequisites

-   You have created a self-signed certificate and saved the certificate to a file. For example, you have created a certificate using OpenSSL and saved it to a file named `example-ca.crt`.
-   You have cluster administrator access for the OpenShift cluster where Red Hat OpenShift AI is installed.
-   You have installed the OpenShift CLI \(`oc`\) as described in the appropriate documentation for your cluster:
    -   [Installing the OpenShift CLI](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/cli_tools/openshift-cli-oc#installing-openshift-cli) for OpenShift Container Platform
    -   [Installing the OpenShift CLI](https://docs.redhat.com/en/documentation/red_hat_openshift_service_on_aws/4/html/cli_tools/openshift-cli-oc#installing-openshift-cli) for Red Hat OpenShift Service on AWS

## About this task

When the cluster-wide CA bundle is updated, the Cluster Network Operator \(CNO\) automatically detects the change and injects the updated bundle into the `odh-trusted-ca-bundle` ConfigMap, making the certificate available to OpenShift AI components.

**Note:** By default, the management state for the Trusted CA bundle is `Managed` \(that is, the `spec.trustedCABundle.managementState` field in the Red Hat OpenShift AI Operator’s DSCI object is set to `Managed`\). If you change this setting to `Unmanaged`, you must manually update the `odh-trusted-ca-bundle` ConfigMap to include the updated cluster-wide CA bundle.

Alternatively, you can add certificates to a custom CA bundle, as described in [Adding certificates to a custom CA bundle](adding-certificates-to-a-custom-ca-bundle.md) for connected environments and [Adding certificates to a custom CA bundle](adding-certificates-to-a-custom-ca-bundle.md) for disconnected environments.

## Procedure

1.  Create a ConfigMap that includes the root CA certificate used to sign the certificate, where `</path/to/example-ca.crt>` is the path to the CA certificate bundle on your local file system:

    ```
    oc create configmap custom-ca \
     	--from-file=ca-bundle.crt=</path/to/example-ca.crt> \
     	-n openshift-config
    ```

2.  Update the cluster-wide proxy configuration with the newly-created ConfigMap:

    ```
    oc patch proxy/cluster \
        	 --type=merge \
       	 --patch='{"spec":{"trustedCA":{"name":"custom-ca"}}}'
    ```


## Verification

Run the following command to verify that all non-reserved namespaces contain the `odh-trusted-ca-bundle` ConfigMap:

```
oc get configmaps --all-namespaces -l app.kubernetes.io/part-of=opendatahub-operator | grep odh-trusted-ca-bundle
```

## Additional resources

-   [Configuring certificates \(OpenShift Container Platform\)](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/security_and_compliance/configuring-certificates)
-   [Injecting a custom CA bundle \(Red Hat OpenShift Service on AWS\)](https://docs.redhat.com/en/documentation/red_hat_openshift_service_on_aws/4/html-single/operators/index#olm-inject-custom-ca_olm-configuring-proxy-support)
-   [Injecting a custom CA bundle \(OpenShift Dedicated\)](https://docs.redhat.com/en/documentation/openshift_dedicated/4/html/operators/administrator-tasks#olm-inject-custom-ca_olm-configuring-proxy-support)
