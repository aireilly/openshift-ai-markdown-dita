---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Create a drift metric by using the CLI {#creating-a-drift-metric-using-cli}

You can use the OpenShift CLI \(`oc`\) to create a data drift metric for a model.

## Prerequisites

-   You are familiar with the specific data set schema and understand the relevant inputs and outputs.
-   Your OpenShift cluster administrator added you as a user to the OpenShift cluster and has installed the TrustyAI service for the project that contains the deployed models.
-   You set up TrustyAI for your project, as described in [Setting up TrustyAI for your project](setting-up-trustyai-for-your-project.md).

## Procedure

1.  Open a new terminal window.

2.  Follow these steps to log in to your OpenShift cluster:

    1.  In the upper-right corner of the OpenShift web console, click your user name and select **Copy login command**.

    2.  After you have logged in, click **Display token**.

    3.  Copy the **Log in with this token** command and paste it in the OpenShift CLI \(`oc`\).

        ```
        $ oc login --token=<token> --server=<openshift_cluster_url>
        ```

3.  Set the `TRUSTY_ROUTE` variable to the external route for the TrustyAI service pod.

    ```
    TRUSTY_ROUTE=https://$(oc get route/trustyai-service --template={{.spec.host}})
    ```

4.  Optionally, get the full list of TrustyAI service endpoints and payloads.

    ```
    curl -H "Authorization: Bearer $TOKEN" --location $TRUSTY_ROUTE/q/openapi
    ```

5.  Use `POST /metrics/drift/meanshift/request` to schedule a recurring drift monitoring metric with the following syntax and payload structure:

    **Syntax**:

    ```
    curl -k -H "Authorization: Bearer $TOKEN" -X POST --location $TRUSTY_ROUTE/metrics/drift/meanshift/request \
     --header 'Content-Type: application/json' \
     --data <payload>
    ```

    **Payload structure**:

    `modelId`
    :   The name of the model to monitor.

    `referenceTag`
    :   The data to use as the reference distribution.

        For example:

        ```
        curl -k -H "Authorization: Bearer $TOKEN" -X POST --location $TRUSTY_ROUTE/metrics/drift/meanshift/request \
             --header 'Content-Type: application/json' \
             --data "{
                         \"modelId\": \"gaussian-credit-model\",
                         \"referenceTag\": \"TRAINING\"
                     }"
        ```
