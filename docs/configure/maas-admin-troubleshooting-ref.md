---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# MaaS administration troubleshooting reference {#maas-admin-troubleshooting-ref}

As a OpenShift AI administrator, you can diagnose and resolve common administrative issues with Models-as-a-Service \(MaaS\) deployment, configuration, and management.

## Component enablement issues {#component-enablement-issues .section}

If the `maas-api` pod fails to start or shows errors after enabling the MaaS component:

-   Check the pod logs for error messages:

    ```terminal
    $ oc logs -n <infrastructure_namespace> -l app.kubernetes.io/name=maas-api
    ```

    where:

    `<infrastructure_namespace>`
    :   Specifies your MaaS infrastructure namespace. The default is `redhat-ai-gateway-infra`.

-   Verify that all prerequisites are met, especially:
    -   `Kuadrant` is running in the `kuadrant-system` namespace
    -   The `maas-default-gateway``Gateway` exists in the `openshift-ingress` namespace
    -   Both `spec.components.aigateway.managementState` and `spec.components.aigateway.modelsAsAService.managementState` are set to `Managed` in the DataScienceCluster

        If `Kuadrant` is not in a ready state:

        1.  Check the `Kuadrant` Operator status:

            ```terminal
            $ oc get kuadrant -n kuadrant-system
            ```

        2.  If the `Kuadrant` resource shows a non-ready status, restart the `Kuadrant` Operator:
            1.  In the OpenShift web console, go to the **Installed Operators** page. The navigation path depends on your OpenShift version:

                -   On OpenShift 4.20 and later, click **Ecosystem** → **Installed Operators**.
                -   On OpenShift 4.19, click **Operators** → **Installed Operators**.
            2.  Select the `kuadrant-system` namespace.
            3.  Click **Red Hat Connectivity Link**.
            4.  From the **Actions** menu, click **Restart**.
        3.  Wait for the Operator to restart and verify that Kuadrant becomes ready:

            ```terminal
            $ oc wait Kuadrant -n kuadrant-system kuadrant --for=condition=Ready --timeout=5m
            ```

-   Check for events related to the MaaS deployment:

    ```terminal
    $ oc get events -n <infrastructure_namespace> --sort-by='.lastTimestamp' | grep maas
    ```

-   Verify that the required RBAC resources were created:

    ```terminal
    $ oc get clusterrole | grep maas
    $ oc get clusterrolebinding | grep maas
    ```


## Dashboard visibility issues {#dashboard-visibility-issues .section}

If MaaS features do not appear in the dashboard:

-   Verify that the MaaS API component is running:

    ```terminal
    $ oc get pods -n <infrastructure_namespace> -l app.kubernetes.io/name=maas-api
    ```

    where:

    `<infrastructure_namespace>`
    :   Specifies your MaaS infrastructure namespace. The default is `redhat-ai-gateway-infra`.

-   Check that the OdhDashboardConfig was updated correctly:

    ```terminal
    $ oc get odhdashboardconfig odh-dashboard-config -n redhat-ods-applications -o yaml | grep -A 2 "dashboardConfig:"
    ```

    Verify the following:

    -   `modelAsService: true` for admin features, including the MaaS governance page
    -   `genAiStudio: true` for user-facing features, including the Models tab in AI asset endpoints
-   Clear your browser cache and hard refresh the dashboard \(Ctrl\+Shift\+R or Cmd\+Shift\+R\).
-   Check the dashboard pod logs for errors:

    ```terminal
    $ oc logs -n redhat-ods-applications $(oc get pods -n redhat-ods-applications -o name | grep dashboard | head -1) --tail=50
    ```

-   Verify that you have the required permissions to view MaaS features. Admin features require administrator access.

## Model visibility issues {#model-visibility-issues .section}

If a model is missing from the available models for MaaS:

-   Verify that you selected **Publish as MaaS** in the Advanced settings during deployment.
-   Check that the `MaaSModelRef` was created:

    ```terminal
    $ oc get maasmodelref -n <your-project-namespace>
    ```

    where:

    `<your-project-namespace>`
    :   Specifies the project namespace where the model is deployed.

-   Check that the MaaS API is running:

    ```terminal
    $ oc get pods -n <infrastructure_namespace> -l app.kubernetes.io/name=maas-api
    ```

    where:

    `<infrastructure_namespace>`
    :   Specifies your MaaS infrastructure namespace. The default is `redhat-ai-gateway-infra`.

-   Verify that the model deployment is in a Ready state:

    ```terminal
    $ oc get llminferenceservice -n <your-project-namespace>
    ```


## User access errors: 403 Forbidden {#user-access-errors-403-forbidden .section}

If users receive 403 Forbidden errors when accessing models through MaaS:

-   Verify that the user has both a subscription and an authorization policy:
    -   A subscription grants quota for specific models with token limits.
    -   An authorization policy is required to authorize groups to access model endpoints through the API gateway.
-   Check that a subscription exists for the user’s groups:

    ```terminal
    $ oc get maassubscriptions -n <infrastructure_namespace>
    ```

    where:

    `<infrastructure_namespace>`
    :   Specifies your MaaS infrastructure namespace. The default is `redhat-ai-gateway-infra`.

-   Verify that the model is included in the subscription:

    ```terminal
    $ oc get maassubscription <subscription-name> -n <infrastructure_namespace> -o yaml
    ```

    where:

    `<subscription-name>`
    :   Specifies the name of the subscription.

-   Check that an authorization policy exists:

    ```terminal
    $ oc get maasauthpolicies -n <infrastructure_namespace>
    ```

-   Verify that the authorization policy includes the user’s groups:

    ```terminal
    $ oc get maasauthpolicy <policy-name> -n <infrastructure_namespace> -o yaml
    ```

    where:

    `<policy-name>`
    :   Specifies the name of the authorization policy.


## Subscription access control issues {#subscription-access-control-issues .section}

If users receive unexpected access denials:

-   Verify that the subscription status is `Active`:

    ```terminal
    $ oc get maassubscription <subscription-name> -n <infrastructure_namespace> -o jsonpath='{.status.phase}'
    ```

    where:

    `<subscription-name>`
    :   Specifies the name of the subscription.

    `<infrastructure_namespace>`
    :   Specifies your MaaS infrastructure namespace. The default is `redhat-ai-gateway-infra`.

-   Check the subscription conditions for errors:

    ```terminal
    $ oc get maassubscription <subscription-name> -n <infrastructure_namespace> -o jsonpath='{.status.conditions}'
    ```

-   Ensure the model deployment is ready:

    ```terminal
    $ oc get llminferenceservice -n <model-namespace>
    ```

    where:

    `<model-namespace>`
    :   Specifies the project namespace where the model is deployed.

-   Check the `Gateway` logs for authorization errors:

    ```terminal
    $ oc logs -n kuadrant-system -l app=authorino --tail=50
    ```

-   Verify that the `MaaSModelRef` exists for the model:

    ```terminal
    $ oc get maasmodelref -n <model-namespace>
    ```


## Subscription management issues {#subscription-management-issues .section}

If users receive access errors when attempting to use models after creating a subscription:

-   Verify that the user’s OpenShift groups are listed in the subscription’s groups.
-   Verify that the model is included in the subscription’s model list.
-   Check that at least one token limit is configured for each model in the subscription.
-   If multiple subscriptions apply to a user, verify that the correct subscription is being used based on priority level \(higher numbers have higher priority\).
-   Check the MaaS API logs for subscription resolution errors:

    ```terminal
    $ oc logs -n <infrastructure_namespace> -l app.kubernetes.io/name=maas-api --tail=50 | grep subscription
    ```

    where:

    `<infrastructure_namespace>`
    :   Specifies your MaaS infrastructure namespace. The default is `redhat-ai-gateway-infra`.

-   Verify that a matching authorization policy was created if you selected that option during subscription creation.

## Subscription phase shows Failed {#subscription-phase-failed .section}

If a subscription shows a `Failed` phase status:

-   Check the subscription status conditions for the failure reason:

    ```terminal
    $ oc describe maassubscription <subscription-name> -n <infrastructure_namespace>
    ```

    where:

    `<subscription-name>`
    :   Specifies the name of the subscription.

    `<infrastructure_namespace>`
    :   Specifies your MaaS infrastructure namespace. The default is `redhat-ai-gateway-infra`.

-   Verify that all referenced models exist and have valid `MaaSModelRef` objects.
-   Ensure that the groups specified in the subscription are valid OpenShift groups.
-   Check that token limits are properly configured for all models.
-   Review the MaaS API logs for detailed error messages:

    ```terminal
    $ oc logs -n <infrastructure_namespace> -l app.kubernetes.io/name=maas-api --tail=100
    ```
