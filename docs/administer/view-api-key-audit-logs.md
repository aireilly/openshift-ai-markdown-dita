---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# View API key revocation audit logs {#view-api-key-audit-logs}

View structured audit logs for Models-as-a-Service API key revocation events to track access control changes and meet compliance requirements.

## Prerequisites

-   You have access to the OpenShift cluster where Red Hat OpenShift AI is deployed.
-   You have permissions to view pod logs in the gateway infrastructure namespace.
-   You have performed at least one API key revocation operation. Audit logs are generated only when revocation operations occur.
-   Optional: Your organization has configured log forwarding to a Security Information and Event Management \(SIEM\) system.

## About this task

All API key revocation events generate structured JSON audit logs that the MaaS API service emits to a standard output. The MaaS API pods run in the gateway infrastructure namespace \(`redhat-ai-gateway-infra`\), not in tenant namespaces. These logs can be accessed through OpenShift logging infrastructure or forwarded to external logging systems for long-term retention and compliance auditing.

## Procedure

1.  View audit logs from the MaaS API deployment in the gateway infrastructure namespace.

    ```
    $ oc logs deployment/maas-api -n redhat-ai-gateway-infra | grep "AUDIT bulk-revoke"
    ```

    The output displays structured JSON audit log entries for all revocation events across all MaaS API pods in the deployment.

2.  Alternatively: View logs from a specific MaaS API pod.

    ```
    $ oc get pods -n redhat-ai-gateway-infra -l app.kubernetes.io/name=maas-api
    ```

    ```
    $ oc logs <maas-api-pod-name> -n redhat-ai-gateway-infra | grep "AUDIT bulk-revoke"
    ```

    where:

    -   `<maas-api-pod-name>` specifies the name of the MaaS API pod with `Running` status from the first command. Do not use pods with `Completed` status, which are cleanup jobs.
    The output displays structured JSON audit log entries for revocation events from the specific pod.

3.  Optional: Query audit logs from your SIEM system for long-term retention and compliance reporting.

    If your organization has configured log forwarding, use your SIEM's query interface to search for events where `body` equals `AUDIT bulk-revoke`. Filter by `audit.actor`, `audit.targetUser`, `audit.targetSubscription`, or `timestamp` as needed for your audit requirements.


## Verification

You can view and analyze API key revocation audit logs to track who revoked keys, when the revocation occurred, and which users or subscriptions were affected.

## Example audit log entry {.example}

```
{
  "severity_text": "INFO",
  "timestamp": "2026-09-28T14:50:07.630009612Z",
  "logger": "maas-api",
  "caller": "api_keys/handler.go:856",
  "body": "AUDIT bulk-revoke",
  "service.name": "maas-api",
  "tenant_name": "models-as-a-service",
  "tenant_namespace": "models-as-a-service",
  "gateway_name": "maas-default-gateway",
  "request_id": "745eac1a-e691-40f4-a820-6e6b8c9d6dd8",
  "audit.action": "bulk-revoke",
  "audit.actor": "sha256:abc123...",
  "audit.tenant": "models-as-a-service",
  "audit.targetUser": "<empty>",
  "audit.targetSubscription": "sha256:def456...",
  "audit.revokedCount": 1,
  "severity_number": 9
}
```

!!! note
    Usernames and subscription names are hashed using SHA-256 for privacy. The `audit.targetUser` field is `<empty>` for subscription-based revocations, and `audit.targetSubscription` is `<empty>` for user-based revocations.
