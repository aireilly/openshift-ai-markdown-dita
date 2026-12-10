---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Enable workbenches to trust certificates {#configuring-a-certificate-for-workbenches}

OpenShift AI workbenches automatically trust the cluster-wide and custom CA bundles. When you configure cluster-wide certificates, the workbench mounts the combined bundle at `/etc/pki/tls/custom-certs/ca-bundle.crt` and presets several environment variables, so that common tools and client libraries use the bundle without extra configuration. Use this procedure to apply the certificate to a workbench and, where required, to point an individual package at the bundle.

## Prerequisites

-   You are logged in to Red Hat OpenShift AI.
-   You have configured cluster-wide certificates, as described in *Adding certificates to a cluster-wide CA bundle*.
-   You have access to a workbench in OpenShift AI.

## About this task

The workbench presets the following environment variables, all of which point to `/etc/pki/tls/custom-certs/ca-bundle.crt`:

`SSL_CERT_FILE`
:   The default CA bundle for OpenSSL and many Python libraries.

`REQUESTS_CA_BUNDLE`
:   The CA bundle for the Python `requests` library.

`PIP_CERT`
:   The CA bundle that `pip` uses to connect to package repositories.

`GIT_SSL_CAINFO`
:   The CA bundle that `git` uses for HTTPS connections.

`KF_PIPELINES_SSL_SA_CERTS`
:   The CA bundle that the Elyra extension reads and passes to the Kubeflow Pipelines SDK \(`kfp`\) when it submits pipelines to the AI pipeline server.

## Procedure

1.  Apply the certificate to the workbench:

    -   For a new workbench, create the workbench after you configure cluster-wide certificates. The workbench trusts the bundle automatically. For more information about how to create workbenches, see [Creating a workbench](../develop/creating-a-project-workbench.dita).
    -   For an existing workbench, stop and then restart the workbench. For more information, see [Starting a workbench](../develop/starting-a-workbench.dita).
    !!! important
        By default, self-signed certificates apply only to workbenches that you create after you configure cluster-wide certificates. Restarting an existing workbench applies the current bundle to it.

2.  Optional: For a package that does not read any of the preset environment variables, pass the certificate path explicitly. For example, the `kfp` package connects to the AI pipeline server by using the `ssl_ca_cert` parameter:

    ```python
    from kfp.client import Client
    
    with open(sa_token_file_path, 'r') as token_file:
        bearer_token = token_file.read()
    
        client = Client(
            host='https://<pipeline_server_route>/',
            existing_token=bearer_token,
            ssl_ca_cert='/etc/pki/tls/custom-certs/ca-bundle.crt'
        )
        print(client.list_experiments())
    ```

    !!! note
        The Elyra extension reads the preset `KF_PIPELINES_SSL_SA_CERTS` variable and applies this bundle automatically when you build and submit pipelines in the visual editor. When you call the `kfp` client directly, as in this example, pass `ssl_ca_cert` explicitly so that the client trusts the bundle.


## Verification

-   Open a terminal in the workbench and confirm that the environment variables point to the bundle file:

    ```
    $ env | grep -E 'SSL_CERT_FILE|REQUESTS_CA_BUNDLE|PIP_CERT|GIT_SSL_CAINFO|KF_PIPELINES_SSL_SA_CERTS'
    ```

    Each variable points to `/etc/pki/tls/custom-certs/ca-bundle.crt`.

-   Confirm that the bundle file exists and contains certificates:

    ```
    $ head -5 /etc/pki/tls/custom-certs/ca-bundle.crt
    ```

    The output begins with a `-----BEGIN CERTIFICATE-----` line.
