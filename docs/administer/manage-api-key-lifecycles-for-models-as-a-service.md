---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Manage API key lifecycles for Models-as-a-Service {#manage-maas-api-key-lifecycle}

Revoke multiple API keys in a single operation using the Models-as-a-Service \(MaaS\) API while maintaining audit compliance and preventing unauthorized access.

## How Red Hat OpenShift AI supports bulk API key revocation {.section}

Red Hat OpenShift AI provides the `/maas-api/v1/api-keys/bulk-revoke` endpoint in the MaaS API that enables administrators to revoke API keys by username or subscription. Key capabilities include authorization enforcement through Subject Access Review checks, dry-run preview mode to assess impact before execution, and structured audit logging for compliance tracking.

## High-level process for managing API key lifecycles {.section}

To manage API key lifecycles efficiently, follow these high-level steps:

1.  Identify the revocation scope based on your operational need: username for user offboarding or subscription for subscription decommissioning.
2.  Preview the impact of bulk revocation using dry-run mode to review the count and list of affected API keys.
3.  Execute the bulk revocation operation to invalidate all keys within the specified scope.
4.  Verify that revoked keys are denied at the authorization layer and review structured audit logs for compliance tracking.

<related-links>
&#10;    <link format="markdown" href="../_shared/openshift-ai/3/3-6-old/administer/revoke-api-keys-by-username_old.md" scope="local">&#10;      <linktext/>&#10;    </link>&#10;    <link format="dita" href="revoke-api-keys-by-username.dita" scope="local"/>&#10;    <link format="markdown" href="revoke-api-keys-by-subscription.md" scope="local">&#10;      <linktext>Revoke API keys by subscription</linktext>&#10;    </link>&#10;    <link format="markdown" href="bulk-api-key-revocation-endpoint-reference.md" scope="local">&#10;      <linktext>Bulk API key revocation endpoint reference</linktext>&#10;    </link>&#10;    <link format="markdown" href="view-api-key-audit-logs.md" scope="local">&#10;      <linktext>View API key revocation audit logs</linktext>&#10;    </link>&#10;  
</related-links>
