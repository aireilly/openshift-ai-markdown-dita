---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Audit logging field truncation {#audit-logging-field-truncation}

The Authorino logging architecture truncates custom field values that exceed the configured byte limit to prevent unbounded log record sizes.

## Logging architecture flow {#logging-architecture-flow .section}

The audit logging pipeline processes custom fields through the following stages:

1.  **TelemetryPolicy** defines custom fields using CEL \(Common Expression Language\) expressions that extract values from the authorization context
2.  **Authorino** evaluates the CEL expressions and extracts field values during authorization decisions
3.  **Field truncation** applies the `loggingFieldsMaxValueBytes` limit to each custom field value
4.  **JSON serialization** writes the decision log with truncated custom fields to stdout

This architecture ensures that large identity strings or request metadata do not produce unbounded log records that could exhaust log storage or impact log ingestion performance.

## The loggingFieldsMaxValueBytes parameter {#loggingfieldsmaxvaluebytes-parameter .section}

The `loggingFieldsMaxValueBytes` parameter in the Authorino CR sets the maximum size in bytes for each custom field value.

Default value
:   1024 bytes

Valid range
:   -   `0` disables truncation entirely
-   Any positive integer sets the truncation limit. Authorino keeps the first N bytes of the value and appends ...\(truncated\) after them, so a truncated value is 14 bytes longer than the limit. Truncation applies to string values; numeric and boolean values are written unchanged.

When truncation applies
:   -   Long client identity strings \(LDAP distinguished names, verbose JWT claims\)
-   Long request paths with query parameters or encoded values
-   Large CEL expression results from complex extraction logic

## Impact on compliance {#impact-on-compliance .section}

Truncated client identity strings may lose the distinguishing information needed to differentiate users in compliance reports. For example:

Original LDAP DN
:   `cn=Jane Smith,ou=Engineering,ou=Department,dc=example,dc=com` \(60 bytes\)

Truncated at 50 bytes
:   `cn=Jane Smith,ou=Engineering,ou=Department,dc=exam...(truncated)`

Two identities that share their first 50 bytes become indistinguishable in the records.

## Truncation indicators {#truncation-indicators .section}

Truncated values end with `...(truncated)`, so you can identify truncated fields by searching for that suffix.

For example, search the Authorino decision logs for truncated values:

```bash
oc logs -n kuadrant-system -l authorino-resource=authorino | grep '(truncated)'
```

Any record that contains the suffix has a truncated field.

## Trade-offs {#trade-offs .section}

Larger truncation limits
:   -   **Benefit**: preserve full client identity information for compliance accuracy
-   **Cost**: increase log volume and log ingestion and storage costs

Smaller truncation limits
:   -   **Benefit**: reduce log volume and storage costs
-   **Cost**: risk losing critical identity information that distinguishes users

## Recommendation {#recommendation .section}

Before deploying audit logging to production:

1.  Identify representative client identity strings from your identity provider \(for example, query your LDAP directory or examine JWT claims from your authentication service\)
2.  Measure the byte length of the longest expected identity strings
3.  Set `loggingFieldsMaxValueBytes` to at least 1.5× the longest identity string length to provide headroom
4.  Test with real authentication credentials in a staging environment
5.  Search the Authorino logs for the `...(truncated)` suffix, as shown in Truncation indicators.

For most environments with username-based authentication \(for example, `user@example.com`\), the default 1024-byte limit is sufficient. LDAP environments with long distinguished names may require 2048 or 4096 bytes.
