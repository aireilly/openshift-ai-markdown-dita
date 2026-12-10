---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Register OpenShell workload identities with SPIRE {#GUID-5ad6d624-8453-44ec-a9ed-d83bc053ac21}

Configure a SPIRE registration that matches OpenShell sandbox supervisors in the intended namespace.

## Prerequisites

You have access to the OpenShell namespace and the approved supervisor registration specification for your SPIRE controller and trust domain.

## Procedure

1.  Identify the labels on supervisors in the OpenShell namespace.

    Use the labels that OpenShell applies to supervisor pods. Check which label identifies the sandbox associated with each supervisor.

2.  Apply the approved registration for the supervisor pods through Zero Trust Workload Identity Manager.

    Check that the registration targets the intended namespace and controller, and that its selector and identity template match the approved supervisor configuration.

3.  Check the SPIRE entry for a matching supervisor.

    The entry matches the intended supervisor and SPIFFE ID. If a fallback registration also matches the supervisor, confirm the approved selection behavior with the SPIRE administrator before proceeding.
