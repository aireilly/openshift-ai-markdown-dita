---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Configure a pipeline server with an external Amazon RDS database {#configuring-a-pipeline-server-with-an-external-amazon-rds-db}

To configure a pipeline server with an external Amazon Relational Database Service \(RDS\) database, you must configure OpenShift AI to trust the certificates issued by its certificate authorities \(CA\).

## Prerequisites

-   You have cluster administrator privileges for your OpenShift cluster.
-   You have logged in to Red Hat OpenShift AI.
-   You have created a project that you can add a pipeline server to.
-   You have an existing S3-compatible object storage bucket, and you have configured your storage account with write access to your S3 bucket.

## About this task

!!! important
    If you are configuring a pipeline server for production pipeline workloads, Red Hat recommends that you use an external MySQL or MariaDB database.

## Procedure

1.  Before configuring your pipeline server, from [Amazon RDS: Certificate bundles by AWS Region](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/UsingWithRDS.SSL.html#UsingWithRDS.SSL.CertificatesAllRegions), download the PEM certificate bundle for the region that the database was created in.

    For example, if the database was created in the `us-east-1` region, download `us-east-1-bundle.pem`.

2.  In a terminal window, log in to the OpenShift cluster where OpenShift AI is deployed.

    ```
    oc login api.<cluster_name>.<cluster_domain>:6443 --web
    ```

3.  Run the following command to fetch the current OpenShift AI trusted CA configuration and store it in a new file:

    ```
    oc get dscinitializations.dscinitialization.opendatahub.io default-dsci -o json | jq '.spec.trustedCABundle.customCABundle' > /tmp/my-custom-ca-bundles.crt
    ```

4.  Run the following command to append the PEM certificate bundle that you downloaded to the new custom CA configuration file:

    ```
    cat us-east-1-bundle.pem >> /tmp/my-custom-ca-bundles.crt
    ```

5.  Run the following command to update the OpenShift AI trusted CA configuration to trust certificates issued by the CAs included in the new custom CA configuration file:

    ```
    oc patch dscinitialization default-dsci --type='json' -p='[{"op":"replace","path":"/spec/trustedCABundle/customCABundle","value":"'"$(awk '{printf "%s\\n", $0}' /tmp/my-custom-ca-bundles.crt)"'"}]'
    ```

6.  Configure a pipeline server, as described in [Configuring a pipeline server](configuring-a-pipeline-server.dita).


## Verification

-   The pipeline server starts successfully.
-   You can import and run AI pipelines.
