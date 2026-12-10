---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Verify the OpenShell deployment {#GUID-714581da-b88d-4abd-beb0-00ae0071d0d9}

Verify that the gateway and dashboard are ready and that an administrator can run a command in a sandbox. Then give a developer the details to access a workspace.

## Prerequisites

-   You completed [Install the OpenShell gateway and dashboard](install-the-openshell-gateway-and-dashboard.md). You have the gateway and dashboard URLs reported by the installer, the target namespace, and permission to inspect workloads in that namespace.
-   You have an OpenShell administrator account and the release-matched OpenShell CLI. You have permission to create a disposable sandbox in the default workspace used in this procedure.

## Procedure

1.  Set *openshell\_namespace* to the namespace from your installation configuration, then check the Helm releases and OpenShift resources:

    ```terminal
    NS="openshell_namespace"
    helm list -n "$NS"
    oc get deployments,pods,services,routes,pvc -n "$NS"
    ```

    The `openshell` and `openshell-dashboard` Helm releases show `deployed`. Both Deployments are ready, their Routes match the URLs reported by the installer, and any required persistent volume claims are bound.

2.  Check the configured container images and running image IDs:

    ```terminal
    oc -n "$NS" get pods -o custom-columns='POD:.metadata.name,IMAGES:.spec.containers[*].image'
    oc -n "$NS" get pods -o custom-columns='POD:.metadata.name,IMAGE_IDS:.status.containerStatuses[*].imageID'
    ```

    Compare the gateway and dashboard chart versions and image references, including the dashboard OAuth2 Proxy image, with the release-matched configuration. If a running image digest differs from the configured digest, verify the relationship using the approved registry metadata. The running image ID can identify a platform-specific manifest.

3.  Sign in as an OpenShell administrator by following [Connect the OpenShell CLI to a gateway](connect-the-openshell-cli-to-a-gateway.md) and [Log in to the OpenShell dashboard as an administrator](log-in-to-the-openshell-dashboard-as-an-administrator.md). Use the URLs reported by the installer and the trust settings for the gateway and identity provider.

4.  Check the selected gateway and CLI authentication:

    ```terminal
    openshell gateway list
    openshell status
    ```

    The selected gateway uses the expected endpoint. The CLI reports `Status: Connected` and `Authentication: Authenticated (OIDC)`.

5.  Choose a unique, short name for *sandbox\_name* and create a disposable sandbox:

    ```terminal
    SANDBOX="sandbox_name"
    openshell sandbox create --name "$SANDBOX" --detach -- sleep 3600
    ```

    The detached process runs for one hour, giving you time to complete the checks.

6.  Check the sandbox phase:

    ```terminal
    openshell sandbox list
    ```

    If the sandbox is still starting, repeat the status check. If it fails to start, inspect the sandbox and workload events before retrying creation.

    Continue when the test sandbox shows `Ready`.

7.  Verify that a command runs inside the sandbox:

    ```terminal
    openshell sandbox exec "$SANDBOX" -- id
    ```

    The command returns the user and group IDs from inside the sandbox. The user ID is nonzero.

8.  In the OpenShell dashboard, open the default workspace and confirm that the test sandbox appears as `Ready`.

9.  Confirm that the developer has membership in the assigned workspace. Give the developer the workspace name, gateway endpoint, and CLI sign-in and certificate trust instructions. Ask the developer to follow [Verifying access to an OpenShell workspace](../develop/verify-access-to-an-openshells-workspace.md) with their own account.
