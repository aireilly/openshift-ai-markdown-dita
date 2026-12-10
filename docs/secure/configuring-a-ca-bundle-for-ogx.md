---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Trust custom certificates from an OGX server {#configuring-a-ca-bundle-for-ogx}

To enable the OGX server to trust certificates that are issued by a self-signed or private Certificate Authority \(CA\), reference a config map that contains the CA certificates from the `spec.server.tlsConfig.caBundle` field of your `OGXServer` custom resource \(CR\).

## Prerequisites

-   You have installed OpenShift 4.19 or later.
-   You have logged in to Red Hat OpenShift AI.
-   You have cluster administrator privileges for your OpenShift cluster.
-   You have activated the OGX Operator in OpenShift AI. For more information, see [Activating the OGX Operator](../develop/activating-the-ogx-operator.md).
-   You have deployed at least one `OGXServer` instance in OpenShift AI. For more information, see [Deploying a OGX server](../develop/deploying-ogx-server.md).
-   You have added the required CAs to the cluster-wide CA bundle or to a custom CA bundle, as described in the following documentation:
    -   For connected environments: [Adding certificates to a cluster-wide CA bundle](adding-certificates-to-a-cluster-ca-bundle.md) and [Adding certificates to a custom CA bundle](adding-certificates-to-a-custom-ca-bundle.md)
    -   For disconnected environments: [Adding certificates to a cluster-wide CA bundle](adding-certificates-to-a-cluster-ca-bundle.md) and [Adding certificates to a custom CA bundle](adding-certificates-to-a-custom-ca-bundle.md).
-   You have installed the OpenShift CLI \(`oc`\) as described in the appropriate documentation for your cluster:
    -   [Installing the OpenShift CLI](https://docs.redhat.com/en/documentation/openshift_container_platform/latest/html/cli_tools/openshift-cli-oc#installing-openshift-cli) for OpenShift Container Platform.
    -   [Installing the OpenShift CLI](https://docs.redhat.com/en/documentation/red_hat_openshift_service_on_aws/4/html/cli_tools/openshift-cli-oc#installing-openshift-cli) for Red Hat OpenShift Service on AWS.

## About this task

!!! important
    When you complete this procedure, the OGX Operator restarts the OGX server pod so that the new certificates take effect. Plan for a brief service interruption when you apply or update the CA bundle on a `OGXServer` CR that is serving production traffic.

The following procedure uses the best pattern of referencing the `odh-trusted-ca-bundle` config map, which OpenShift AI automatically maintains in every non-reserved namespace. To use a dedicated config map, or to reference a config map in a different namespace, see the following documentation for the alternative configuration patterns:

-   For connected environments, see [CA bundle configuration for OGX](about-ca-bundle-configuration-for-ogx.md).
-   For disconnected environments, see [CA bundle configuration for OGX](ca-bundle-configuration-for-ogx.md).

## Procedure

1.  Log in to the OpenShift AI web console as a cluster administrator.

2.  From the **Project** list, select the project that contains your `OGXServer` CR.

3.  Confirm that the `odh-trusted-ca-bundle` config map is present in your project:

    1.  In the **Administrator** perspective, click **Workloads** → **ConfigMaps**.

    2.  In the list of config maps, locate `odh-trusted-ca-bundle` and click its name.

    3.  Confirm that the config map contains the following two keys, both of which the OGX Operator reads:

        `ca-bundle.crt`
        :   The cluster-wide CA bundle that the Cluster Network Operator \(CNO\) injects.

        `odh-ca-bundle.crt`
        :   Custom CAs that you have added through the `customCABundle` field of the DSCI object.

4.  Label the `odh-trusted-ca-bundle` in the `ConfigMap` so that the OGX Operator can detect it:

    ```terminal
    $ oc label configmap odh-trusted-ca-bundle ogx.io/watch=true -n <namespace>
    ```

    The OGX Operator cache filters `ConfigMap` by the `ogx.io/watch=true` label. The Operator cannot find the `ConfigMap` without this label.

5.  Reference the `odh-trusted-ca-bundle` config map from your `OGXServer` CR.

    1.  Click **Home** → **Search**.

    2.  From the **Resources** list, search for `OGXServer` and select it. The cluster also exposes a OGX resource, which is an internal OpenShift AI resource that is managed by the Red Hat OpenShift AI Operator. Do not select `OGX`.

    3.  From the list of `OGXServer` instances, click the name of the instance that you want to update.

    4.  Click the **YAML** tab.

    5.  Add a `tlsConfig.caBundle` field to the spec, as shown in the following example:

        ```yaml
        apiVersion: ogx.io/v1beta1
        kind: OGXServer
        metadata:
          name: my-ogx
          namespace: my-ogx-namespace
        spec:
          distribution:
            name: rh-dev
          workload:
            replicas: 1
          tlsConfig:
            caBundle:
              configMapName: odh-trusted-ca-bundle
              configMapKeys:
                - ca-bundle.crt
                - odh-ca-bundle.crt
        ```

        -   `configMapName` - Specifies the name of the source config map.
        -   `configMapKeys` - Specifies the keys in the source config map that the OGX Operator reads. The OGX Operator concatenates the certificates from all listed keys into a single bundle.
    6.  Click **Save**. The OGX server pod automatically redeploys with the updated bundle.


## Verification

1.  In a terminal window, log in to your OpenShift cluster from the OpenShift CLI \(`oc`\):

    ```
    $ oc login --token=<token> --server=<openshift_cluster_url>
    ```

2.  Confirm that the OGX Operator created the managed CA bundle config map. The managed config map is named `<instance-name>-ca-bundle`:

    ```
    $ oc get configmap <instance-name>-ca-bundle -n <namespace>
    ```

    The output shows the managed config map.

3.  Confirm that the `OGXServer` CR reports a successful CA bundle configuration in its status:

    ```
    $ oc get ogxserver <instance-name> -n <namespace> -o yaml
    ```

    In the `status.conditions` field of the output, verify that the `DeploymentReady` condition has `status: "True"` and that no condition reports a CA bundle validation failure in its `message` field.

4.  Confirm that the OGX server pod is running with the CA bundle mounted:

    ```
    $ oc get pods -n <namespace> -l app.kubernetes.io/instance=<instance-name>
    ```

5.  Confirm that the CA bundle file is present in the server container at the expected mount path and that the `SSL_CERT_FILE` environment variable points to it:

    ```
    $ oc exec -n <namespace> <pod-name> -- ls -l /etc/ssl/certs/ca-bundle/ca-bundle.crt
    ```

    ```
    $ oc exec -n <namespace> <pod-name> -- printenv SSL_CERT_FILE
    ```

    The output of the `printenv` command shows `/etc/ssl/certs/ca-bundle/ca-bundle.crt`.

6.  Confirm that the bundle file contains the expected CA certificates:

    ```
    $ oc exec -n <namespace> <pod-name> -- \
      head -20 /etc/ssl/certs/ca-bundle/ca-bundle.crt
    ```

    The output begins with a `-----BEGIN CERTIFICATE-----` line, followed by the encoded certificate data of the first certificate in the bundle.

7.  Confirm that the OGX server can establish a trusted TLS connection to your external endpoint by sending a test request from inside the pod:

    ```
    $ oc exec -n <namespace> <pod-name> -- \
      curl -sS -o /dev/null -w "%{http_code}\n" <external-endpoint-url>
    ```

    A successful HTTP status code, such as `200`, indicates that the certificate chain is validated. A `curl` error that mentions a self-signed certificate or a certificate verification failure indicates that the bundle does not include the correct issuing CA.
