---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Hide the usage data collection section in the dashboard UI {#hiding-usage-data-collection-ui}

You can hide the **Usage data collection** section from the OpenShift AI dashboard by using the `disableTracking` feature flag.

## Prerequisites

-   You have logged in to OpenShift AI as a user with OpenShift AI administrator privileges.
-   You have installed the OpenShift CLI \(`oc`\).

## About this task

When enabled, this flag removes the UI section from **Settings** → **General settings** and prevents users from viewing or modifying the usage data collection setting through the dashboard interface.

## Procedure

1.  Hide the usage data collection UI section by patching the dashboard configuration:

    ```terminal
    $ oc patch odhdashboardconfig odh-dashboard-config \
      -n <namespace> \
      --type=merge \
      -p '{"spec":{"dashboardConfig":{"disableTracking":true}}}'
    ```

    where:

    `<namespace>`
    :   Specifies your application namespace. The namespace defaults to `redhat-ods-applications` unless customized in the `DataScienceClusterInitialization` \(`DSCI`\).


## Verification

-   Verify that the `disableTracking` feature flag is set to `true`:

    ```terminal
    $ oc get odhdashboardconfig odh-dashboard-config \
      -n <namespace> \
      -o jsonpath='{.spec.dashboardConfig.disableTracking}{"\n"}'
    ```

    where:

    `<namespace>`
    :   Specifies your application namespace. The namespace defaults to `redhat-ods-applications` unless customized in the DSCI.

        The command returns `true`.

-   Wait up to two minutes for the dashboard to refresh the configuration. In the OpenShift AI dashboard, navigate to **Settings** → **General settings** and verify that the **Usage data collection** section does not appear.

## Additional resources

-   [Dashboard configuration options](../reference/ref-dashboard-configuration-options.md)
