---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# NeMo Guardrails custom resource configuration reference {#nemo-guardrails-custom-resource-configuration-reference}

Review configuration options that the NeMo Guardrails custom resource \(CR\) supports.

```yaml
apiVersion: trustyai.opendatahub.io/v1alpha1
kind: NemoGuardrails
metadata:
  name: <name>
  annotations:
    security.opendatahub.io/enable-auth: 'true'
spec:
  nemoConfigs:
    - name: <config_name>
      configMaps:
        - <configmap_name>
      default: <boolean>
  replicas: <integer>
  exposeRoute: <boolean>
  env:
    - name: <env_var_name>
      value: <env_var_value>
    - name: <env_var_from_secret>
      valueFrom:
        secretKeyRef:
          name: <secret_name>
          key: <secret_key>
  template:
    pod:
      mcpGateway:
        name: <gateway_name>
        namespace: <gateway_namespace>
  caBundleConfig:
    configMapName: <ca_bundle_configmap>
```

**NemoGuardrails CR parameters**

<table>
<thead>
<tr><th>Parameter</th><th>Type</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p><code>metadata.name</code></p></td><td><p>String</p></td><td><p>Name of the NemoGuardrails resource. This name is used for the deployment, service, and route.</p></td></tr>
<tr><td><p><code>metadata.annotations.security.opendatahub.io/enable-auth</code></p></td><td><p>String</p></td><td><p>Enables authentication for the NeMo Guardrails route. Set to <code>'true'</code> to require authentication.</p></td></tr>
<tr><td><p><code>spec.nemoConfigs</code></p></td><td><p>List</p></td><td><p>List of NeMo configurations to load. Each configuration can reference multiple <code>ConfigMaps</code>.</p></td></tr>
<tr><td><p><code>spec.nemoConfigs[].name</code></p></td><td><p>String</p></td><td><p>Name of the configuration. This creates a directory at <code>/app/config/&lt;name&gt;</code> inside the container. Must contain only alphanumeric characters, dashes, and underscores.</p></td></tr>
<tr><td><p><code>spec.nemoConfigs[].configMaps</code></p></td><td><p>List</p></td><td><p>List of <code>ConfigMap</code> names containing NeMo configuration files. All files from these <code>ConfigMaps</code> are mounted to <code>/app/config/&lt;name&gt;</code>.</p></td></tr>
<tr><td><p><code>spec.nemoConfigs[].default</code></p></td><td><p>Boolean</p></td><td><p>Indicates whether this configuration is the default. If no configuration is set as default, the first entry in <code>nemoConfigs</code> is used.</p></td></tr>
<tr><td><p><code>spec.replicas</code></p></td><td><p>Integer</p></td><td><p>Number of replicas for the NeMo Guardrails deployment. Default is <code>1</code>. Minimum is <code>1</code>.</p></td></tr>
<tr><td><p><code>spec.exposeRoute</code></p></td><td><p>Boolean</p></td><td><p>Optional. Controls whether the operator creates an external route to the NeMo Guardrails server. Default is <code>true</code>. Set to <code>false</code> to deploy NeMo Guardrails as a cluster-internal service only, for example, when a gateway such as Models-as-a-Service (MaaS) manages client access. The internal service remains available in both cases. If you change this value from <code>true</code> to <code>false</code>, the operator deletes the existing route.</p></td></tr>
<tr><td><p><code>spec.env</code></p></td><td><p>List</p></td><td><p>List of environment variables for the NeMo Guardrails container. Use this to set configuration values or provide credentials.</p></td></tr>
<tr><td><p><code>spec.env[].name</code></p></td><td><p>String</p></td><td><p>Name of the environment variable.</p></td></tr>
<tr><td><p><code>spec.env[].value</code></p></td><td><p>String</p></td><td><p>Value of the environment variable. Use this for non-sensitive configuration.</p></td></tr>
<tr><td><p><code>spec.env[].valueFrom.secretKeyRef</code></p></td><td><p>Object</p></td><td><p>Reference to a secret key for sensitive values. Use this instead of <code>value</code> for credentials and tokens.</p></td></tr>
<tr><td><p><code>spec.template.pod.mcpGateway</code></p></td><td><p>Object</p></td><td><p>Optional. Configuration for Model Context Protocol (MCP) Gateway integration. When specified, the operator discovers the referenced MCP Gateway and provisions an <code>EnvoyFilter</code> for guardrail enforcement on agent tool calls.</p></td></tr>
<tr><td><p><code>spec.template.pod.mcpGateway.name</code></p></td><td><p>String</p></td><td><p>Optional. Name of the Kubernetes <code>Gateway</code> resource that the target <code>MCPGatewayExtension</code> references in its <code>targetRef.name</code> field. The operator searches for an <code>MCPGatewayExtension</code> whose <code>targetRef.name</code> matches this value. If omitted, the operator auto-discovers the first <code>MCPGatewayExtension</code> in the specified namespace. Must match the pattern <code>^([a-z0-9]([-a-z0-9.]*[a-z0-9])?)?$</code>.</p></td></tr>
<tr><td><p><code>spec.template.pod.mcpGateway.namespace</code></p></td><td><p>String</p></td><td><p>Optional. Namespace of the <code>MCPGatewayExtension</code> resource. Must match the pattern <code>^([a-z0-9]([-a-z0-9.]*[a-z0-9])?)?$</code>.</p></td></tr>
<tr><td><p><code>spec.template.pod.affinity</code></p></td><td><p>Object</p></td><td><p>Optional. Pod scheduling affinity constraints.</p></td></tr>
<tr><td><p><code>spec.template.pod.tolerations</code></p></td><td><p>List</p></td><td><p>Optional. Pod tolerations for scheduling.</p></td></tr>
<tr><td><p><code>spec.template.pod.nodeSelector</code></p></td><td><p>Map</p></td><td><p>Optional. Key-value pairs for node scheduling.</p></td></tr>
<tr><td><p><code>spec.caBundleConfig</code></p></td><td><p>Object</p></td><td><p>Configuration for custom CA bundle. Use this if your model serving endpoint uses a custom certificate authority.</p></td></tr>
<tr><td><p><code>spec.caBundleConfig.configMapName</code></p></td><td><p>String</p></td><td><p>Name of the <code>ConfigMap</code> containing the custom CA bundle.</p></td></tr>
</tbody>
</table>

## Status fields {#nemoguardrails-status-fields .section}

The `NemoGuardrails` CR includes status fields that report the results of MCP Gateway discovery and Body-Based Routing \(BBR\) plugin detection. You can inspect these fields to verify that the integration is working correctly and to troubleshoot discovery failures.

!!! note
    When `spec.exposeRoute` is `false`, the operator reports the `Route` condition with the reason `RouteDisabled`, the message `Route is not required`, and a status of `False`. This condition is normal and does not indicate a failure. The deployment still reaches the `Ready` phase, because it does not wait for the OpenShift router to admit an external route.

**MCP Gateway status fields**

<table>
<thead>
<tr><th>Field</th><th>Type</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p><code>status.mcpGateway.mcpGatewayFound</code></p></td><td><p>Boolean</p></td><td><p>Indicates whether the MCP Gateway was successfully discovered. <code>true</code> when an <code>MCPGatewayExtension</code> resource was found and its referenced Kubernetes <code>Gateway</code> exists.</p></td></tr>
<tr><td><p><code>status.mcpGateway.mcpGatewayError</code></p></td><td><p>String</p></td><td><p>Error message if MCP Gateway discovery failed. Empty when <code>mcpGatewayFound</code> is <code>true</code>.</p></td></tr>
<tr><td><p><code>status.bbrPlugin.bbrPluginFound</code></p></td><td><p>Boolean</p></td><td><p>Indicates whether the BBR <code>ext_proc</code> plugin was detected in the gateway namespace. <code>true</code> when an <code>EnvoyFilter</code> containing the <code>envoy.filters.http.ext_proc.bbr</code> sub-filter is found.</p></td></tr>
<tr><td><p><code>status.bbrPlugin.bbrPluginError</code></p></td><td><p>String</p></td><td><p>Error message if BBR plugin detection failed. Empty when <code>bbrPluginFound</code> is <code>true</code>.</p></td></tr>
</tbody>
</table>

**Status field interpretation**

<table>
<thead>
<tr><th><code>mcpGatewayFound</code></th><th><code>bbrPluginFound</code></th><th>Meaning</th></tr>
</thead>
<tbody>
<tr><td><p><code>true</code></p></td><td><p><code>true</code></p></td><td><p>The integration is complete. The operator has provisioned the <code>mcp-sse-strip</code><code>EnvoyFilter</code> and guardrails are active on MCP Gateway traffic.</p></td></tr>
<tr><td><p><code>true</code></p></td><td><p><code>false</code></p></td><td><p>The MCP Gateway was discovered but the BBR plugin <code>EnvoyFilter</code> is missing. Install the BBR <code>ext_proc</code> plugin in the gateway namespace.</p></td></tr>
<tr><td><p><code>false</code></p></td><td><p>Not reported</p></td><td><p>The MCP Gateway was not discovered. Verify that <code>MCPGatewayExtension</code> resources exist in the specified namespace and that the referenced <code>Gateway</code> resource is deployed.</p></td></tr>
</tbody>
</table>

**Example: MCP Gateway integration**

You can configure NeMo Guardrails to enforce guardrails on agent tool calls flowing through the MCP Gateway:

```yaml
apiVersion: trustyai.opendatahub.io/v1alpha1
kind: NemoGuardrails
metadata:
  name: guardrails-mcp
  annotations:
    security.opendatahub.io/enable-auth: 'true'
spec:
  nemoConfigs:
    - name: safety-config
      configMaps:
        - safety-config
  template:
    pod:
      mcpGateway:
        name: my-mcp-gateway
        namespace: mcp-gateway-system
```

-   `spec.template.pod.mcpGateway.name` specifies the name of the Kubernetes `Gateway` resource that the target `MCPGatewayExtension` references in its `targetRef.name` field. Omit this field to auto-discover the first `MCPGatewayExtension` in the namespace.
-   `spec.template.pod.mcpGateway.namespace` specifies the namespace where the `MCPGatewayExtension` resource is deployed.

**Example: Multiple configurations**

You can deploy NeMo Guardrails with multiple configurations and switch between them using the `config_id` parameter in API requests:

```yaml
spec:
  nemoConfigs:
    - name: strict-filtering
      configMaps:
        - strict-config
      default: true
    - name: lenient-filtering
      configMaps:
        - lenient-config
```

Use the configuration in API requests:

```terminal
$ curl -k -X POST $GUARDRAILS_ROUTE/v1/chat/completions \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $(oc whoami -t)" \
  -d '{
    "model": "<model_name>",
    "messages":[{"role":"user","content":"Hello"}],
    "guardrails": {"config_id": "lenient-filtering"}
  }'
```

**Example: Scaling replicas**

Increase the number of replicas for higher availability and throughput:

```yaml
spec:
  replicas: 3
  nemoConfigs:
    - name: my-config
      configMaps:
        - my-config
```

**Example: Disabling the external rout**

If a gateway such as Models-as-a-Service manages client access to NeMo Guardrails, you can prevent the operator from creating an external route:

```yaml
spec:
  exposeRoute: false
  nemoConfigs:
    - name: my-config
      configMaps:
        - my-config
```

## Additional resources

-   [NeMo Guardrails Configuration Overview](https://docs.nvidia.com/nemo/guardrails/configure-guardrails/overview)
-   [Defining Flows in Colang](https://docs.nvidia.com/nemo/guardrails/configure-guardrails/colang/colang-2/language-reference/defining-flows)
-   [Python Actions](https://docs.nvidia.com/nemo/guardrails/configure-guardrails/colang/colang-2/language-reference/python-actions)
