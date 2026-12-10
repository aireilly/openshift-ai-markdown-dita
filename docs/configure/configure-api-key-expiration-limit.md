---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Configure the API key expiration limit {#configure-api-key-expiration-limit}

In Red Hat OpenShift AI, you can set a maximum expiration period for API keys to enforce security policies and prevent users from creating keys with extended expiration periods.

## Prerequisites

-   You have cluster administrator privileges for the OpenShift cluster where OpenShift AI is installed.
-   You have deployed Models-as-a-Service.
-   The `MaasTenantConfig` custom resource named `default-tenant` exists in the `models-as-a-service` namespace.

!!! note
    Changes to `maxExpirationDays` apply only to API keys created after the change. Existing keys retain their original expiration dates.

## Procedure

-   Edit the `MaasTenantConfig` custom resource to configure the API key expiration limit, using one of the following methods:

    Using the OpenShift console
    :   1.  In the OpenShift console, navigate to **Administration** → **CustomResourceDefinitions**.
2.  Search for `MaasTenantConfig` and click the resource name.
3.  Click the **Instances** tab.
4.  Click **default-tenant**.
5.  Click the **YAML** tab.
6.  In the YAML editor, locate the `spec` section and add or update the `apiKeys` configuration:

    ```yaml
    spec:
      apiKeys:
        maxExpirationDays: 90
    ```

    The YAML file uses the following field:

    `maxExpirationDays`
    :   Specifies the maximum allowed expiration in days for API keys. Common values: 30 for one month, 90 for three months, or 365 for one year. If not set, the default is 90 days.

        1.  Click **Save**.
    Using the OpenShift CLI
    :   Run the following command:

        ```terminal
        $ oc patch maastenantconfigs.maas.opendatahub.io default-tenant -n models-as-a-service \
          --type merge \
          -p '{"spec":{"apiKeys":{"maxExpirationDays":90}}}'
        ```


## Verification

-   Confirm that the `maxExpirationDays` value is set on the `MaasTenantConfig` resource:

    ```terminal
    $ oc get maastenantconfigs.maas.opendatahub.io default-tenant -n models-as-a-service -o jsonpath='{.spec.apiKeys.maxExpirationDays}'
    ```

    The output is the value you configured, for example, `90`.

-   Optional: Test that the limit is enforced by attempting to create an API key with an expiration period that exceeds the configured maximum. The request receives a 400 Bad Request response with an error message indicating the expiration exceeds the configured maximum.

## Additional resources

-   [MaasTenantConfig custom resource reference](maas-tenant-config-reference.md)
