---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Access built-in alerts {#accessing-built-in-alerts}

The centralized observability stack deploys a Prometheus Alertmanager instance that provides a common set of built-in alerts for OpenShift AI components. These alerts monitor critical platform conditions, such as operator downtime, crashlooping pods, and unresponsive services.

## Prerequisites

-   You have OpenShift AI administrator privileges.
-   The observability stack is enabled as described in *Enabling the observability stack*.
-   You know the monitoring namespace, for example `redhat-ods-monitoring`.
-   You have installed the OpenShift CLI \(`oc`\) as described in the appropriate documentation for your cluster:
    -   [Installing the OpenShift CLI](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/cli_tools/openshift-cli-oc#installing-openshift-cli) for OpenShift Container Platform
    -   [Installing the OpenShift CLI](https://docs.redhat.com/en/documentation/red_hat_openshift_service_on_aws/4/html/cli_tools/openshift-cli-oc#installing-openshift-cli) for Red Hat OpenShift Service on AWS

## About this task

By default, the Alertmanager is internal to the cluster and is not exposed through a route. You can access the Alertmanager web interface locally by using the OpenShift CLI \(`oc`\).

## Procedure

1.  In a terminal window, log in to the OpenShift CLI \(`oc`\) as a cluster administrator:

    ```terminal
    $ oc login https://api.198.51.100.10:6443
    ```

2.  Verify that the Alertmanager pods are running in the monitoring namespace:

    ```terminal
    $ oc get pods -n redhat-ods-monitoring | grep alertmanager
    ```

    Example output:

    ```terminal
    alertmanager-data-science-monitoringstack-0   2/2   Running   0   2h
    alertmanager-data-science-monitoringstack-1   2/2   Running   0   2h
    ```

3.  Confirm that a ClusterIP service exposes the Alertmanager web interface on port 9093:

    ```terminal
    $ oc get svc -n redhat-ods-monitoring | grep alertmanager
    ```

    Example output:

    ```terminal
    data-science-monitoringstack-alertmanager     ClusterIP   198.51.100.5   <none>   9093/TCP
    ```

4.  Start a local port forward to the Alertmanager service:

    ```terminal
    $ oc port-forward svc/data-science-monitoringstack-alertmanager 9093:9093 -n redhat-ods-monitoring
    ```

5.  In a web browser, open the following URL to access the Alertmanager web interface:

    ```terminal
    http://localhost:9093
    ```


## Verification

-   Confirm that the Alertmanager web interface opens at [`http://localhost:9093`](http://localhost:9093) and displays active alerts for OpenShift AI components.
