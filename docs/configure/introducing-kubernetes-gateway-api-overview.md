---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Migrate custom images to Kubernetes Gateway API {#introducing-kubernetes-gateway-api-overview}

Previously, the standard setup of JupyterLab and code-server leveraged OpenShift Routes and unique hostnames or subdomains for each workbench. Traffic was directed to the pod, and the application inside the pod usually served content from the root path \(/\). Red Hat OpenShift AI now leverages the Kubernetes Gateway API for request routing. This architecture replaces individual OpenShift Routes and Ingress resources with path-based routing through a single entry point.
