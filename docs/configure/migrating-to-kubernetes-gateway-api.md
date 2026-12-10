---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Migrate custom workbench images to the Kubernetes Gateway API {#migrating-to-kubernetes-gateway-api}

To ensure that your workbench maintains compatibility with the latest versions of Red Hat OpenShift AI, update your custom workbench images to the Kubernetes Gateway API to support this path-based model.

## Prerequisites

-   You are a Red Hat OpenShift AI user with OpenShift AI administrator privileges.
-   Your OpenShift cluster version is at least version 4.19.
-   Your Red Hat OpenShift AI Operator version is at least version 3.0.
-   Your system can build custom workbench images

## Procedure

1.  Implement required health check endpoints. The Gateway API requires a specific endpoint to verify workbench pod availability.

    -   Configure the application to return an `HTTP 200` status at: `GET /{NB_PREFIX}/api`.
2.  Configure culler support:

    To support automatic idleness culling, the workbench must expose kernels and terminal status as JSON arrays. Ensure the application implements these endpoints:

    -   `GET /{NB_PREFIX}/api/kernels`
    -   `GET /{NB_PREFIX}/api/terminals`
3.  Use relative URLs throughout your application.

    !!! note
        Avoid hardcoded absolute paths such as `/static/app.js` or `/api/data`. These paths bypass the `{NB_PREFIX}` and cannot be routed by the Gateway. Instead, use relative paths like `static/app.js` or `api/data`, which resolve correctly within the prefixed context.

        If your application contains hardcoded absolute URLs that cannot be modified, you must use NGINX as a reverse proxy to handle path translation. See *Migrating your custom workbench images to the Kubernetes Gateway API using NGINX* for configuration details.

4.  Configure your application’s base path.

    If your framework supports a configurable base path or root path, set it to the value of the `NB_PREFIX` environment variable. This ensures that generated URLs, redirects, and static asset references include the correct prefix.

    For example, in Python frameworks you can set `root_path` \(FastAPI\) or `APPLICATION_ROOT` \(Flask\). In JavaScript frameworks, configure the base URL or public path setting accordingly.


## Verification

-   Click on your workbench through the **Workbenches** tab on the project details page. Verify that the page loads correctly. If the page displays without formatting or functional errors, the `${NB_PREFIX}` variable is configured correctly.
-   Use the OpenShift CLI to verify the gateway can reach the health endpoint:

    ```
    oc exec <pod-name> -- curl -I http://localhost:8888/${NB_PREFIX}/api
    ```

    The command should return an `HTTP/1.1 200 OK` response.

-   Monitor the Gateway Controller logs for `No route matched` errors. These errors indicate that the workbench is sending responses that lack the required path-based routing prefix.
