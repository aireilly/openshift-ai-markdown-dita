---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Migrate custom workbench images to the Kubernetes Gateway API with NGINX {#migrating-to-kubernetes-gateway-api-with-nginx}

If your application does not support base path configuration, you will need NGINX to handle the path translation.

## Prerequisites

-   You are a Red Hat OpenShift AI user with OpenShift AI administrator privileges.
-   Your OpenShift cluster version is at least version 4.19.
-   Your Red Hat OpenShift AI Operator version is at least version 3.0.
-   Your system can build custom workbench images.

## Procedure

1.  Update redirects to preserve `NB_PREFIX`. All redirects must include `${NB_PREFIX}` to keep requests within the Gateway route:

    ```
    # ❌ BAD - Strips prefix
    location = ${NB_PREFIX} {
        return 302 $custom_scheme://$http_host/myapp/;
    }
    
    # ✅ GOOD - Preserves prefix
    location ${NB_PREFIX} {
        return 302 $custom_scheme://$http_host${NB_PREFIX}/myapp/;
    }
    ```

2.  Add a prefix-aware proxy location that matches the full prefixed path, and strips the prefix before proxying.

    ```
    location ${NB_PREFIX}/myapp/ {
        # Strip the prefix before proxying to backend
        rewrite ^${NB_PREFIX}/myapp/(.*)$ /$1 break;
    
        # Proxy to your application
        proxy_pass http://localhost:8080/;
        proxy_http_version 1.1;
    
        # Essential for WebSocket support
        proxy_set_header Upgrade $http_upgrade;
        proxy_set_header Connection $connection_upgrade;
    
        # Long timeout for interactive sessions
        proxy_read_timeout 20d;
    
        # Pass through important headers
        proxy_set_header Host $http_host;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $custom_scheme;
    }
    ```

3.  Update health check endpoints to preserve the prefix:

    ```
    # Health check endpoint
    location = ${NB_PREFIX}/api {
        return 302 ${NB_PREFIX}/myapp/healthz/;
        access_log off;
    }
    ```


## Verification

-   Verify that the page loads correctly. If the page displays without formatting or functional errors, the $\{NB\_PREFIX\} variable is configured correctly.
-   Use the OpenShift CLI to verify the gateway can reach the health endpoint:

    ```
    oc exec <pod-name> -- curl -I http://localhost:8888/${NB_PREFIX}/api
    ```

    The command should return an `HTTP/1.1 200 OK` response.

-   Monitor the Gateway Controller logs for `No route matched` errors. These errors indicate that the workbench is sending responses that lack the required path-based routing prefix.
