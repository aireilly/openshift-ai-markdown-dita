---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Configure the OpenShift AI Operator logger {#configuring-the-operator-logger}

You can change the log level for the OpenShift AI Operator by setting the `.spec.devFlags.logLevel` flag for the **DSC Initialization** \(`DSCI`\) custom resource during runtime. If you do not set a `logLevel` value, the logger uses the `info` log level by default.

## Prerequisites

-   You have administrator access to the `DSCInitialization` resources in the OpenShift cluster.
-   You have installed the OpenShift CLI \(`oc`\) as described in the appropriate documentation for your cluster:
    -   [Installing the OpenShift CLI](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/cli_tools/openshift-cli-oc#installing-openshift-cli) for OpenShift Container Platform
    -   [Installing the OpenShift CLI](https://docs.redhat.com/en/documentation/red_hat_openshift_service_on_aws/4/html/cli_tools/openshift-cli-oc#installing-openshift-cli) for Red Hat OpenShift Service on AWS

## About this task

The log level that you set with `.spec.devFlags.logLevel` applies only to the `rhods-operator` itself, not to the individual OpenShift AI components that the Operator manages.

The following table describes the available log levels:

**Available log levels for the OpenShift AI Operator**

<table>
<thead>
<tr><th>Log level</th><th>Severity</th><th>Verbosity</th><th>Output format</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p><code>error</code></p></td><td><p>N/A</p></td><td><p>Low</p></td><td><p>JSON</p></td><td><p>Restricts logging output to <code>error</code> messages only.</p></td></tr>
<tr><td><p><code>info</code></p></td><td><p><code>0</code></p></td><td><p>Medium</p></td><td><p>JSON</p></td><td><p>Enables standard informational logs and <code>error</code>. Default when not set.</p></td></tr>
<tr><td><p><code>debug</code></p></td><td><p><code>-1</code></p></td><td><p>High</p></td><td><p>JSON</p></td><td><p>Enables all logs: <code>debug</code>, <code>info</code>, and <code>error</code>.</p></td></tr>
<tr><td><p>Custom numeric</p></td><td><p><code>1</code> or higher</p></td><td><p>Very High</p></td><td><p>JSON</p></td><td><p>Fine-grained controller execution logging for advanced troubleshooting. Higher integers yield progressively more detailed tracing output.</p></td></tr>
</tbody>
</table>

## Procedure

1.  Log in to the OpenShift as a cluster administrator.

2.  Go to the **Installed Operators** page. The navigation path depends on your OpenShift version:

    -   On OpenShift 4.20 and later, click **Ecosystem** → **Installed Operators**.
    -   On OpenShift 4.19, click **Operators** → **Installed Operators**.
3.  Click the **DSC Initialization** tab.

4.  Click the **default-dsci** object.

5.  Click the **YAML** tab.

6.  In the `spec` section, update the `.spec.devFlags.logLevel` flag with the log level that you want to set.

    ```yaml
    apiVersion: dscinitialization.opendatahub.io/v2
    kind: DSCInitialization
    metadata:
      name: default-dsci
    spec:
      devFlags:
        logLevel: debug
    ```

7.  Click **Save**.

8.  **Alternatively**, to configure the log level from the OpenShift CLI \(`oc`\), run the following command:

    ```terminal
    $ oc patch dsci default-dsci -p '{"spec":{"devFlags":{"logLevel":"debug"}}}' --type=merge
    ```


## Verification

-   If you set the log level to `error`, logs generate infrequently and only capture critical execution failures and errors.
-   If you set the log level to `info` \(or leave it unset\), logs generate at a standard frequency and include `info` and `error` messages.
-   If you set the log level to `debug`, logs generate often and include all `debug`, `info`, and `error` messages.
-   If you set the log level to a numeric value \(such as `1`, `2`, or `3`\), logs generate at an extremely high frequency, exposing deep, fine-grained controller execution data for advanced troubleshooting. Higher integers yield progressively more detailed tracing output.

**View the OpenShift AI Operator logs**

1.  Log in to the OpenShift CLI \(`oc`\).
2.  Run the following command to stream logs from all Operator pods:

    ```bash
    for pod in $(oc get pods -l name=rhods-operator -n redhat-ods-operator -o name); do
      oc logs -f "$pod" -n redhat-ods-operator &
    done
    ```

    The Operator pod logs open in your terminal.

    !!! tip
        Press `Ctrl+C` to stop viewing. To fully stop all log streams, run `kill $(jobs -p)`.


You can also view each Operator pod log in the OpenShift console by navigating to **Workloads** → **Pods**, selecting the **`redhat-ods-operator`** project, clicking a pod name, and then clicking the **Logs** tab.
