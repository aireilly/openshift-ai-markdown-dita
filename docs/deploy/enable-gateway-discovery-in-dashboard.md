---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Show the Gateway field in the model deployment wizard {#enable-gateway-discovery-in-dashboard}

The **Gateway** field is on by default. If an admin hid it, set the `llmGatewayField` option to `true` to show it again.

## Prerequisites

-   You have cluster administrator access to OpenShift.
-   You have enabled distributed inference with the Gateway API installed. For more information, see [Enabling distributed inference](enabling-distributed-inference.dita).

## About this task

The field is hidden only when the `OdhDashboardConfig` resource sets `llmGatewayField` to `false`. This can happen after an upgrade, if an admin set the value in an earlier release.

## Procedure

1.  Check the value of the `llmGatewayField` option by running the following command:

    ```bash
    $ oc get odhdashboardconfig odh-dashboard-config -n redhat-ods-applications -o jsonpath='{.spec.dashboardConfig.llmGatewayField}'
    ```

    An empty result means that the default applies, and the field is shown.

2.  If the value is `false`, set it to `true` by running the following command:

    ```bash
    $ oc patch odhdashboardconfig odh-dashboard-config \
    -n redhat-ods-applications \
    --type merge \
    -p '{"spec":{"dashboardConfig":{"llmGatewayField":true}}}'
    ```


## Verification

1.  Log in to the OpenShift AI dashboard.
2.  In the navigation menu, click **AI hub**.
3.  Click a project name, then click **Deploy model**.
4.  Check that the **Gateway** field is in the **Advanced settings** step.
