---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Path-based routing for workbench access {#understanding-path-based-routing}

Path-based routing is a traffic management strategy where an API Gateway or load balancer sends requests to specific backend services based on the URL path provided by the client.

The Kubernetes Gateway API introduces path-based routing to your workbench image updating workflow.

**Key architectural change**

-   OpenShift Route \(Previous\)

    External: /notebook/user/workbench/app/ → Route strips prefix → Container receives: /app/

-   Gateway API \(New\)

    External: /notebook/user/workbench/app/ → Gateway preserves full path \(path-based routing\) → Container receives: /notebook/user/workbench/app/


If your application redirects to paths outside of the `${NB_PREFIX}`, the Gateway cannot route those requests back to your application. The path-based matching at the Gateway level requires all traffic to stay within the configured prefix.

!!! important
    Your application \(or reverse proxy\) must handle the full path including the prefix and never redirect outside of it.

    Any request from a browser to a different path will **not** be routed to the workbench container. This is because the routing, handled by the Gateway API uses the same value as the environment variable \(`NB_PREFIX`\) that is injected into the workbench at runtime.
