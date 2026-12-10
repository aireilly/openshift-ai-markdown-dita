---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Disable usage data collection by using the CLI {#disabling-usage-data-collection-cli}

You can disable the collection of usage data for OpenShift AI by using the OpenShift CLI \(`oc`\). When disabled, OpenShift AI does not send usage data to Red Hat.

## Prerequisites

-   You have cluster administrator privileges for your OpenShift cluster.
-   You have installed the OpenShift CLI \(`oc`\).

## Procedure

1.  Disable usage data collection by patching the segment key configuration:

    ```terminal
    $ oc patch configmap odh-segment-key-config \
      -n _<namespace>_ \
      --type=merge \
      -p '{"data":{"segmentKeyEnabled":"false"}}'
    ```

    where:

    `<namespace>`
    :   Specifies your application namespace. The namespace defaults to `redhat-ods-applications` unless customized in the DSCI.

        !!! note
            To re-enable usage data collection, set the `"segmentKeyEnabled"` value to `"true"`.


## Verification

-   Verify that the segment key is disabled:

    ```terminal
    $ oc get configmap odh-segment-key-config \
      -n _<namespace>_ \
      -o jsonpath='{.data.segmentKeyEnabled}{"\n"}'
    ```

    where:

    `<namespace>`
    :   Specifies your application namespace. The namespace defaults to `redhat-ods-applications` unless customized in the DSCI.

        The command returns `false`.

-   Verify the segment key API returns an empty value.
    -   Port forward the dashboard service:

        ```terminal
        $ oc -n _<namespace>_ port-forward svc/rhods-dashboard 8443:8443
        ```

        where:

        `<namespace>`
        :   Specifies your application namespace. The namespace defaults to `redhat-ods-applications` unless customized in the DSCI.

    -   From another terminal, run the following command:

        ```terminal
        $ curl -sk -H "Authorization: Bearer $(oc whoami -t)" https://127.0.0.1:8443/api/segment-key
        ```

        When usage data collection is disabled, the `segmentKey` value is empty.

-   In the OpenShift AI dashboard, navigate to **Settings** → **General settings** and verify that the **Usage data collection** checkbox shows the option as disabled.

## Additional resources

-   [Managing the collection of usage data](managing-collection-of-usage-data.md)
-   [Hiding the usage data collection UI section](hiding-usage-data-collection-ui.md)
