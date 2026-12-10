---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Verify SPIFFE workload identity for a sandbox {#GUID-9e32535a-7a92-40e7-b15e-41a9d63fb3bf}

Check Workload API socket provisioning and the SPIRE registration for a newly created OpenShell sandbox supervisor.

## Prerequisites

You have enabled native SPIFFE integration, applied the approved supervisor registration, and can create a sandbox in an authorized workspace.

## Procedure

1.  Create a new test sandbox in the authorized workspace and wait until it is ready.

2.  Identify the supervisor pod associated with the new sandbox.

    Use the sandbox identifier to distinguish its supervisor from those for other sandboxes.

3.  Inspect the supervisor's SPIFFE CSI mount and socket configuration.

    Use the supported verification method to check that a socket exists at the configured location.

    The supervisor has the SPIFFE CSI volume and a Workload API socket at the configured path.

4.  Check that the SPIRE entry matches the new supervisor.

    Compare the pod identity selector and the registered SPIFFE ID with the supervisor pod and approved registration. Check whether a fallback registration also matches.


## Verification

The checks confirm socket provisioning and the presence of the expected registration. SVID issuance and access to an external service require separate checks.
