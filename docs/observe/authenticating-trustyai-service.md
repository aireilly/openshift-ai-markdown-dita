---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Authenticate the TrustyAI service {#authenticating-trustyai-service}

To access TrustyAI service external endpoints, you must provide OAuth proxy \(oauth-proxy\) authentication. You must obtain a user token, or a token from a service account with sufficient privileges, and then pass the token to the TrustyAI service when using `curl` commands.

## Prerequisites

-   You have installed the OpenShift CLI \(`oc`\) as described in the appropriate documentation for your cluster:
    -   [Installing the OpenShift CLI](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/cli_tools/openshift-cli-oc#installing-openshift-cli) for OpenShift Container Platform
    -   [Installing the OpenShift CLI](https://docs.redhat.com/en/documentation/red_hat_openshift_service_on_aws/4/html/cli_tools/openshift-cli-oc#installing-openshift-cli) for Red Hat OpenShift Service on AWS
-   Your OpenShift cluster administrator added you as a user to the OpenShift cluster and has installed the TrustyAI service for the project that contains the deployed models.

## Procedure

1.  Open a new terminal window.

2.  Follow these steps to log in to your OpenShift cluster:

    1.  In the upper-right corner of the OpenShift web console, click your user name and select **Copy login command**.

    2.  After you have logged in, click **Display token**.

    3.  Copy the **Log in with this token** command and paste it in the OpenShift CLI \(`oc`\).

        ```
        $ oc login --token=<token> --server=<openshift_cluster_url>
        ```

3.  Enter the following command to set a user token variable on OpenShift:

    ```
    export TOKEN=$(oc whoami -t)
    ```


## Verification

-   Enter the following command to check the user token variable:

    ```
    echo $TOKEN
    ```


## Next steps

When running `curl` commands, pass the token to the TrustyAI service using the Authorization header. For example:

```
curl -H "Authorization: Bearer $TOKEN" $TRUSTY_ROUTE
```
