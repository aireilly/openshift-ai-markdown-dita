---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Llama Stack to OGX migration {#llama-stack-to-ogx-migration}

Starting in OpenShift AI version 3.5EA1, Llama Stack is being fully renamed to OGX. This creates breaking changes in any applications created with the Llama Stack Operator.

The following charts show the naming changes of the components, environment variables, and field changes.

**Name Mapping**

<table>
<thead>
<tr><th><b>Component</b></th><th><b>Previous name</b></th><th><b>New name</b></th></tr>
</thead>
<tbody>
<tr><td><p>API Group</p></td><td><p><code>llamastack.io</code></p></td><td><p><code>ogx.io</code></p></td></tr>
<tr><td><p>API Version</p></td><td><p><code>v1alpha1</code></p></td><td><p><code>v1beta1</code></p></td></tr>
<tr><td><p>Kind</p></td><td><p><code>LlamaStackDistribution</code></p></td><td><p><code>OGXServer</code></p></td></tr>
<tr><td><p>Plural</p></td><td><p><code>llamastackdistributions</code></p></td><td><p><code>ogxservers</code></p></td></tr>
<tr><td><p>Short Name</p></td><td><p><code>llsd</code></p></td><td><p><code>ogxserver</code></p></td></tr>
<tr><td><p>Container Name</p></td><td><p><code>llama-stack</code></p></td><td><p><code>ogx</code></p></td></tr>
<tr><td><p>App Label</p></td><td><p><code>app: llama-stack</code></p></td><td><p><code>app: ogx</code></p></td></tr>
<tr><td><p>Managed-by</p></td><td><p><code>llama-stack-operator</code></p></td><td><p><code>ogx-operator</code></p></td></tr>
<tr><td><p>Watch Label</p></td><td><p><code>llamastack.io/watch: "true"</code></p></td><td><p><code>ogx.io/watch: "true"</code></p></td></tr>
<tr><td><p>Mount Path</p></td><td><p><code>/.llama</code></p></td><td><p><code>/.ogx</code></p></td></tr>
<tr><td><p>Leader Election ID</p></td><td><p><code>81d5736e.llamastack.io</code></p></td><td><p><code>54e06e98.ogx.io</code></p></td></tr>
</tbody>
</table>

**Environment Variables**

<table>
<thead>
<tr><th><b>Previous name</b></th><th><b>New name</b></th><th><b>Additional details</b></th></tr>
</thead>
<tbody>
<tr><td><p><code>LLS_PORT</code></p></td><td><p><code>OGX_PORT</code></p></td><td><p>Container port for the server</p></td></tr>
<tr><td><p><code>LLS_WORKERS</code></p></td><td><p><code>OGX_WORKERS</code></p></td><td><p>Number of uvicorn worker processes</p></td></tr>
<tr><td><p><code>LLAMA_STACK_CONFIG</code></p></td><td><p><code>OGX_CONFIG</code></p></td><td><p>Path to the server config file</p></td></tr>
</tbody>
</table>

**Status Field Changes**

<table>
<thead>
<tr><th><b>Old Path</b></th><th><b>New Path</b></th></tr>
</thead>
<tbody>
<tr><td><p><code>.status.version.llamaStackServerVersion</code></p></td><td><p><code>.status.version.serverVersion</code></p></td></tr>
<tr><td><p><code>.status.routeURL</code></p></td><td><p><code>.status.externalURL</code></p></td></tr>
</tbody>
</table>

The following YAML examples display the changes in specifications. For example: OGXServer CRs, network configurations, and workload configurations.

**Workload Configuration**

Previous workload configuration \(flat on spec\):

```yaml
spec:
  replicas: 2
  server:
    distribution:
      name: rh-dev
    containerSpec:
      env:
        - name: MY_VAR
          value: "hello"
    storage:
      size: "20Gi"
```

New workload configuration \(grouped under `spec.workload`\):

```yaml
spec:
  distribution:
    name: rh-dev
  workload:
    replicas: 2
    storage:
      size: "20Gi"
    overrides:
      env:
        - name: MY_VAR
          value: "hello"
```

**Network Configurations**

Previous network configurations \(`spec.network`\):

```yaml
spec:
  network:
    exposeRoute: true
    allowedFrom:
      namespaces: ["my-app"]
      labels: ["team=frontend"]
```

New network configurations\(`spec.network`\):

```yaml
spec:
  network:
    externalAccess:
      enabled: true
    policy:
      enabled: true
      ingress:
        - from:
            - namespaceSelector:
                matchLabels:
                  kubernetes.io/metadata.name: my-app
            - namespaceSelector:
                matchLabels:
                  team: frontend
          ports:
            - protocol: TCP
              port: 8321
```
