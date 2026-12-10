---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Configure usage-log forwarding to the hub {#configure-usage-log-forwarding-ai-grid}

Enable MaaS usage-log collection on sites, attach cluster identity, and forward the logs to the hub store that organization dashboards query.

## Prerequisites

You are a cluster or monitoring administrator on a site, with the OpenShift AI observability module and the OpenTelemetry Operator installed.

The hub cluster has a LokiStack or compatible OTLP log store, and you have a bearer credential for it.

MaaS subscriptions that must appear in organization views carry an organization association.

## About this task

Usage logs are the source for organization and user usage dashboards. The MaaS gateway emits a structured log record for each inference request. The usage-log collector enriches each record with the source cluster identity and the requesting organization and user, then forwards the records to the hub. Organization and user identity is captured only when you enable it in the MaaS configuration.

## Procedure

1.  On the site, create a Secret in the monitoring namespace that holds the hub store bearer credential under the `token` key.

2.  Configure usage-log forwarding in the `DataScienceClusterInitialization` \(DSCI\) custom resource.

    Merge the following fragment into `spec.monitoring` on the DSCI resource, substituting your Secret name, cluster identity, and hub OTLP endpoint.

    ```
    spec:
      monitoring:
        managementState: Managed
        usageLogs:
          credentialSecret: hub-usage-logs-auth
          attributes:
            cluster_name: spoke-a
            cluster_id: "<spoke-cluster-id>"
          exporters:
            otlphttp/hub:
              endpoint: https://loki.hub.example.com/api/logs/v1/infrastructure/otlp
    ```

    The `attributes` values stamp the source-cluster identity on every record sent to the hub. Organization and user identity comes from each MaaS log record. To also keep a local copy of usage logs on the site, add a `storage` section under `usageLogs`; when `storage` is omitted, the collector forwards only.

3.  On the site, enable MaaS identity capture in the relevant `MaasTenantConfig` resource.

    ```
    spec:
      telemetry:
        enabled: true
        logs:
          captureOrganization: true
          captureUser: true
    ```

    Organization capture requires organization attribution on the subscription, supplied by `MaaSSubscription.spec.organization.id`. User capture is disabled by default and must be enabled for user-scoped usage views. Records that are missing an identity are still ingested, but they are excluded from identity-scoped query results.

4.  On the hub, confirm that the receiving LokiStack indexes the `organization_id` and `user_id` resource attributes on the receiving tenant.

    Indexing applies to newly ingested logs only. The MaaS read proxy matches these attributes when it enforces organization and user scoping, so both the collector grouping and the hub index are required.

5.  Verify the pipeline.

    Check that the `UsageLogsCollectorAvailable` condition on the `Monitoring` resource is `true`, and that forwarding is reported in `status.usageLogsForwarding`. Then send inference traffic through the MaaS gateway by using a subscription with the expected organization association. Query the store as an organization administrator to confirm that the records carry the expected organization, user, and cluster identity.


## Verification

Inference usage records from the site reach the hub with cluster, organization, model, subscription, and user attribution, and they appear in organization and user usage views.

## Next steps

If an identity-scoped query returns no records, check source capture and subscription attribution, the collector resource attributes, the hub indexes, the read endpoint configuration, and the query time range. A record that is accepted without the required identity or index does not match the read proxy's stream selector.

## Additional resources

-   [Cross-cluster observability](cross-cluster-observability-overview.md)
-   [How usage data is collected](how-ai-grid-usage-data-is-collected.md)
