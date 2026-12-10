---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
indexterm: Configure Authorino to enable custom audit logging fields
---

# Authorino CR logging parameters {#authorino-cr-logging-parameters .reference}

The Authorino custom resource logging parameters control custom audit field enrichment in authorization decision logs.

## enableLoggingFields {#enableloggingfields .section}

Enables custom fields in Authorino authorization decision logs from the gateway-scoped TelemetryPolicy.

Type
:   Boolean

Default
:   `false`

When `true`
:   Authorino enriches decision logs with custom fields defined in the TelemetryPolicy, such as `custom.client_identity`, `custom.request_method`, `custom.request_path`, and `custom.client_anonymous`. The TelemetryPolicy names these fields without the `custom.` prefix; Authorino adds the prefix in the record.

When `false`
:   Only the decision itself is logged: timestamp, request ID, whether the request was authorized, and the response \(OK, UNAUTHENTICATED, or PERMISSION\_DENIED\).

Performance impact
:   Negligible when enabled but no custom fields are defined in the TelemetryPolicy. Minimal overhead for field extraction when custom fields are configured. The opt-in design ensures no impact on clusters without audit logging enabled.

## loggingFieldsMaxValueBytes {#loggingfieldsmaxvaluebytes .section}

Maximum size in bytes for each custom logging field value.

Type
:   Integer

Default
:   `1024`

Valid range
:   `0` \(no truncation\) to any positive integer

Recommendation
:   -   `1024` bytes is sufficient for most client identity strings
-   `2048` or `4096` for long LDAP distinguished names or JWT claims
-   `0` to disable truncation when every field value is known to be bounded, since values are recorded exactly as the request sent them.

Trade-off
:   Larger values increase log volume and storage cost. Smaller values risk truncating critical identity information that distinguishes users.

Truncation behavior
:   Authorino truncates each custom field value at the byte boundary. Truncated values end with `...(truncated)`.

## Relationship to TelemetryPolicy {#relationship-to-telemetrypolicy .section}

The gateway-scoped TelemetryPolicy defines which custom fields Authorino includes in its decision logs. A TelemetryPolicy covers whatever its `targetRef` names: a policy that targets the inference Gateway covers every `LLMInferenceService` instance exposed through that gateway.

Enabling `enableLoggingFields` in the Authorino CR activates the custom audit field extraction. The custom fields defined in the TelemetryPolicy only appear in logs when `enableLoggingFields: true`.

## Example: minimal configuration {#example-minimal-configuration .section}

The examples show the fields to set on the Authorino custom resource that RHCL creates, named authorino in the kuadrant-system namespace. Edit that resource rather than creating a new one. The examples omit `logLevel` and `logMode`, which default to info and production; set them explicitly if the existing resource overrides them, as in .

```yaml
apiVersion: operator.authorino.kuadrant.io/v1beta1
kind: Authorino
metadata:
  name: authorino
  namespace: kuadrant-system
spec:
  enableLoggingFields: true
```

This configuration enables custom logging fields with the default 1024-byte truncation limit.

## Example: no truncation {#example-no-truncation .section}

```yaml
apiVersion: operator.authorino.kuadrant.io/v1beta1
kind: Authorino
metadata:
  name: authorino
  namespace: kuadrant-system
spec:
  enableLoggingFields: true
  loggingFieldsMaxValueBytes: 0
```

This configuration disables field value truncation entirely.

## Example: custom truncation limit {#example-custom-truncation-limit .section}

```yaml
apiVersion: operator.authorino.kuadrant.io/v1beta1
kind: Authorino
metadata:
  name: authorino
  namespace: kuadrant-system
spec:
  enableLoggingFields: true
  loggingFieldsMaxValueBytes: 2048
```

This configuration increases the truncation limit to 2048 bytes for environments with longer identity strings.
