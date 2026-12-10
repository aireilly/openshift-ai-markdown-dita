---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Delete a bias metric by using the CLI {#deleting-a-bias-metric-using-cli}

You can use the OpenShift CLI \(`oc`\) to delete a bias metric for a model.

## Prerequisites

-   You have installed the OpenShift CLI \(`oc`\) as described in the appropriate documentation for your cluster:
    -   [Installing the OpenShift CLI](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/cli_tools/openshift-cli-oc#installing-openshift-cli) for OpenShift Container Platform
    -   [Installing the OpenShift CLI](https://docs.redhat.com/en/documentation/red_hat_openshift_service_on_aws/4/html/cli_tools/openshift-cli-oc#installing-openshift-cli) for Red Hat OpenShift Service on AWS
-   You have a user token for authentication as described in [Authenticating the TrustyAI service](authenticating-trustyai-service.md).
-   There is an existing bias metric that you want to delete.

## Procedure

1.  Open a new terminal window.

2.  Follow these steps to log in to your OpenShift cluster:

    1.  In the upper-right corner of the OpenShift web console, click your user name and select **Copy login command**.

    2.  After you have logged in, click **Display token**.

    3.  Copy the **Log in with this token** command and paste it in the OpenShift CLI \(`oc`\).

        ```
        $ oc login --token=<token> --server=<openshift_cluster_url>
        ```

3.  In the OpenShift CLI \(`oc`\), get the route to the TrustyAI service:

    ```
    TRUSTY_ROUTE=https://$(oc get route/trustyai-service --template={{.spec.host}})
    ```

4.  Optional: To list all currently active requests for a metric, use `GET /metrics/{{metric}}/requests`. For example, to list all currently scheduled SPD metrics, type:

    ```
    curl -H "Authorization: Bearer $TOKEN" -X GET --location "$TRUSTY_ROUTE/metrics/spd/requests"
    ```

    Alternatively, to list all currently scheduled metric requests, use `GET /metrics/all/requests`.

    ```
    curl -H "Authorization: Bearer $TOKEN" -X GET --location "$TRUSTY_ROUTE/metrics/all/requests"
    ```

5.  To delete a metric, send an HTTP `DELETE` request to the `/metrics/$METRIC/request` endpoint to stop the periodic calculation, including the id of periodic task that you want to cancel in the payload. For example:

    ```
    curl -H "Authorization: Bearer $TOKEN" -X DELETE --location "$TRUSTY_ROUTE/metrics/spd/request" \
        -H "Content-Type: application/json" \
        -d "{
              \"requestId\": \"3281c891-e2a5-4eb3-b05d-7f3831acbb56\"
            }"
    ```


## Verification

Use `GET /metrics/{{metric}}/requests` to list all currently active requests for the metric and verify the metric that you deleted is not shown. For example:

```
curl -H "Authorization: Bearer $TOKEN" -X GET --location "$TRUSTY_ROUTE/metrics/spd/requests"
```
