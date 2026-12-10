---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Verify access to an OpenShell workspace {#GUID-eced407f-0f09-4c2b-8238-7ef1c0bd00ca}

Check that the OpenShell CLI is connected to your gateway and that your account can access the workspace for your agent workload.

## Prerequisites

-   Your OpenShell administrator has given you the gateway connection details and workspace name and has granted your account access to that workspace.
-   You have configured the OpenShell CLI for that gateway and signed in by using the CLI OIDC procedure. Use the certificate trust settings that your administrator provided.

## About this task

Signing in to the gateway identifies your account. Workspace membership determines whether that account can access the workspace.

## Procedure

1.  Check the connection and authentication status:

    ```terminal
    $ openshell status
    ```

    Confirm that the CLI reports `Status: Connected` and `Authentication: Authenticated (OIDC)`.

2.  Check the account you are using:

    ```terminal
    $ openshell whoami
    ```

    Confirm that the identity shown matches the account you intend to use.

3.  Retrieve your workspace:

    ```terminal
    $ openshell workspace get workspace_name
    ```

    Replace *workspace\_name* with the name that your administrator provided.

    The CLI returns details for the workspace. If it reports that your account is not a member, ask your OpenShell administrator to verify the workspace name and your membership.


## Verification

Your CLI session is authenticated and your account can access the workspace.
