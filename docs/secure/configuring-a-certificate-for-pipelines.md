---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Enable pipeline servers to connect to secured endpoints {#configuring-a-certificate-for-pipelines}

By default, OpenShift AI includes OpenShift cluster-wide certificates in the `odh-trusted-ca-bundle` config map. These cluster-wide certificates cover most components, such as workbenches and model servers. However, the pipeline server might require additional Certificate Authority \(CA\) configuration, especially when interacting with external systems that use self-signed or custom certificates.

## Prerequisites

-   You have cluster administrator access for the OpenShift cluster where Red Hat OpenShift AI is installed.
-   You have created a self-signed certificate and saved the certificate to a file. For example, you have created a certificate using OpenSSL and saved it to a file named `example-ca.crt`.
-   You have configured a pipeline server and it is available. For more information, see [Configuring a pipeline server](../develop/configuring-a-pipeline-server.dita).
-   You have installed the OpenShift CLI \(`oc`\) as described in the appropriate documentation for your cluster:
    -   [Installing the OpenShift CLI](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/cli_tools/openshift-cli-oc#installing-openshift-cli) for OpenShift Container Platform
    -   [Installing the OpenShift CLI](https://docs.redhat.com/en/documentation/red_hat_openshift_service_on_aws/4/html/cli_tools/openshift-cli-oc#installing-openshift-cli) for Red Hat OpenShift Service on AWS

## About this task

You have the following options for adding the certificate for AI pipelines:

-   For disconnected environments:
    -   Add them to the cluster-wide CA bundle, as described in [Adding certificates to a cluster-wide CA bundle](adding-certificates-to-a-cluster-ca-bundle.md).
    -   Add them to a custom bundle as described in [Adding certificates to a custom CA bundle](adding-certificates-to-a-custom-ca-bundle.md).
-   For connected environments:
    -   Add them to the cluster-wide CA bundle, as described in [Adding certificates to a cluster-wide CA bundle](adding-certificates-to-a-cluster-ca-bundle.md).
    -   Add them to a custom bundle as described in [Adding certificates to a custom CA bundle](adding-certificates-to-a-custom-ca-bundle.md).
-   Provide a CA bundle that is only used for AI pipelines, as described in the following procedure.

## Procedure

1.  Log in to the OpenShift web console as a cluster administrator.

2.  Create a config map with the required bundle for your target AI pipeline:

    1.  In the **Administrator** perspective, click **Workloads** → **ConfigMaps**.

    2.  From the **Project** list, select the project that contains the target AI pipeline.

    3.  Click **Create ConfigMap**.

    4.  In the **Configure via** section, select the **YAML view** option.

        The **Create ConfigMap** page opens, with default YAML code automatically added.

    5.  Update the default YAML code for the required bundle for your target AI pipeline:

        ```yaml
        kind: ConfigMap
        apiVersion: v1
        metadata:
          name: custom-ca-bundle
        data:
          ca-bundle.crt: |
            # contents of ca-bundle.crt
        ```

    6.  Click **Create**.

3.  Update the `.spec.apiServer.cABundle` field of the underlying `DataSciencePipelinesApplication` \(DSPA\):

    1.  Click **Home** → **Search**.

    2.  From the **Resources** list, search for `DataSciencePipelinesApplication` and then select it from the list of results.

    3.  Click the **YAML** tab.

    4.  Add or update the following snippet to the `.spec.apiServer.cABundle` field:

        ```yaml
        apiVersion: datasciencepipelinesapplications.opendatahub.io/v1
        kind: DataSciencePipelinesApplication
        metadata:
          name: data-science-dspa
        spec:
          apiServer:
            cABundle:
              configMapName: custom-ca-bundle
              configMapKey: ca-bundle.crt
        ```

        where:

        `configMapName`
        :   Required. Specifies the name of the source config map that you created.

        `configMapKey`
        :   Required. Specifies the key in the source config map that holds the CA bundle.

    5.  Optional: To mount the bundle at a path or file name other than the default `/dsp-custom-certs/dsp-ca.crt`, set the `caBundleFileMountPath` and `caBundleFileName` fields under `spec.apiServer`:

        ```yaml
        spec:
          apiServer:
            caBundleFileMountPath: /tmp/custom-dsp-certs
            caBundleFileName: custom-dsp-ca.crt
        ```

        where:

        `caBundleFileMountPath`
        :   Optional. Overrides the default mount directory, `/dsp-custom-certs`.

        `caBundleFileName`
        :   Optional. Overrides the default file name, `dsp-ca.crt`.

    6.  Click **Save** to save your changes. The pipeline server pod automatically redeploys with the updated bundle.

        !!! note
            The pipeline controller generates a managed config map that is named `dsp-trusted-ca-<dspa-name>`. For example, a DSPA named `dspa` produces a managed config map that is named `dsp-trusted-ca-dspa`. The running pipeline server pod mounts this managed config map, not any source config map that you create.

            The controller creates this managed config map even when you do not set `cABundle`. When `podToPodTLS` is enabled, which is the default, the controller always adds the cluster service CA to the managed config map. When you set `cABundle`, the controller adds the CA certificates from your source config map to the same managed config map.


## Verification

-   In a terminal window, log in to your OpenShift cluster and confirm that the pipeline controller generated the managed CA bundle config map, which is named `dsp-trusted-ca-<dspa-name>`:

    ```
    $ oc get configmap dsp-trusted-ca-<dspa-name> -n <namespace>
    ```

-   Get the name of the pipeline API server pod, which has the `ds-pipeline-<dspa-name>-` prefix:

    ```
    $ oc get pods -n <namespace> | grep ds-pipeline-<dspa-name>-
    ```

-   Confirm that the CA bundle is mounted in the pipeline API server container at the default path, `/dsp-custom-certs/`:

    ```
    $ oc exec -n <namespace> <pipeline-api-server-pod> -c ds-pipeline-api-server -- \
      ls -l /dsp-custom-certs/
    ```

    If you set `caBundleFileMountPath` or `caBundleFileName`, substitute your configured mount path and file name.

-   Confirm that the bundle file contains the expected certificates:

    ```
    $ oc exec -n <namespace> <pipeline-api-server-pod> -c ds-pipeline-api-server -- \
      cat /dsp-custom-certs/dsp-ca.crt | head -5
    ```

    The output begins with a `-----BEGIN CERTIFICATE-----` line.

-   Confirm that the pipeline API server sets the related certificate environment variables:

    ```
    $ oc exec -n <namespace> <pipeline-api-server-pod> -c ds-pipeline-api-server -- \
      env | grep -iE 'CABUNDLE|SSL_CERT_DIR|ARTIFACT_COPY'
    ```

    The output includes `SSL_CERT_DIR`, which lists `/dsp-custom-certs` first \(for example, `SSL_CERT_DIR=/dsp-custom-certs:/etc/ssl/certs:/etc/pki/tls/certs`\), and the `ARTIFACT_COPY_STEP_CABUNDLE_*` variables.
