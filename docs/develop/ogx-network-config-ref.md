---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# NetworkPolicy configuration {#ogx-network-config-ref}

The OGX operator creates a per-instance `NetworkPolicy` for each `OGXServer`. By default, only ingress is enforced. The `NetworkPolicy` uses `podSelector` matching on app: `ogx` and `app.kubernetes.io/instance: <instance-name>` to target only that instance’s pods.

## Default NetworkPolicy rules {#_default_networkpolicy_rules .section}

**Default ingress peers**

<table>
<thead>
<tr><th>Peer</th><th>Selector</th><th>Purpose</th></tr>
</thead>
<tbody>
<tr><td><p>Same-namespace pods</p></td><td><p><code>podSelector: {}</code></p></td><td><p>Allow all pods in the OGXServer’s namespace</p></td></tr>
<tr><td><p>Operator namespace</p></td><td><p><code>namespaceSelector: {matchLabels: {kubernetes.io/metadata.name: &lt;operator-ns&gt;}}</code></p></td><td><p>Allow operator to reach OGX for status probes</p></td></tr>
<tr><td><p>OpenShift router</p></td><td><p><code>namespaceSelector: {matchLabels: {network.openshift.io/policy-group: ingress}}</code></p></td><td><p>Allow ingress controller traffic, only when spec.network is configured</p></td></tr>
</tbody>
</table>

The following peer is enabled only when `spec.monitoring.metricsPort > 0`

**Monitoring ingress rule**

<table>
<thead>
<tr><th>Peer</th><th>Port</th><th>Purpose</th></tr>
</thead>
<tbody>
<tr><td><p>Monitoring namespaces</p></td><td><p>Metrics port (TCP)</p></td><td><p>Allow Prometheus scraping from namespaces with <code>network.openshift.io/policy-group: monitoring</code></p></td></tr>
</tbody>
</table>

## Custom network access rules {#_custom_network_access_rules .section}

The CRD `spec.network.policy` provides full control over NetworkPolicy behavior:

<table>
<thead>
<tr><th>Field</th><th>Type</th><th>Default</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p><code>spec.network.policy.enabled</code></p></td><td><p><code>bool</code></p></td><td><p><code>true</code></p></td><td><p>Set <code>false</code> to disable the <code>NetworkPolicy</code> entirely</p></td></tr>
<tr><td><p><code>spec.network.policy.ingress</code></p></td><td><p><code>[]NetworkPolicyIngressRule</code></p></td><td><p>Generated defaults</p></td><td><p>Custom ingress rules — replaces all defaults when specified</p></td></tr>
<tr><td><p><code>spec.network.policy.egress</code></p></td><td><p><code>[]NetworkPolicyEgressRule</code></p></td><td><p>None</p></td><td><p>Custom egress rules — adds <code>Egress</code> to <code>policyTypes</code></p></td></tr>
<tr><td><p><code>spec.network.policy.policyTypes</code></p></td><td><p><code>[]PolicyType</code></p></td><td><p><code>["Ingress"]</code></p></td><td><p>Enforced policy types</p></td></tr>
</tbody>
</table>

-   When custom ingress rules are provided, the operator does not combine them with defaults. The custom rules completely replace the generated rules. This gives the deployer full control, however the deployer must explicitly include same-namespace and operator-namespace peers if those are still needed.
-   When egress rules are provided, the operator automatically injects a `kube-dns` egress rule to ensure pods can resolve DNS. The `policyTypes` field is automatically set to `["Ingress", "Egress"]`.

    Example YAML to restrict ingress to a specific namespace
    :   ```yaml
spec:
  network:
    policy:
      ingress:
      - from:
        - namespaceSelector:
            matchLabels:
              kubernetes.io/metadata.name: my-gateway-namespace
        ports:
        - protocol: TCP
          port: 8321
```


**OpenShift AI specific rules**

<table>
<thead>
<tr><th>Label</th><th>Value</th><th>Purpose</th></tr>
</thead>
<tbody>
<tr><td><p><code>network.openshift.io/policy-group</code></p></td><td><p><code>ingress</code></p></td><td><p>Identifies router/ingress controller namespaces. Included as default peers when <code>spec.network</code> is configured</p></td></tr>
<tr><td><p><code>network.openshift.io/policy-group</code></p></td><td><p><code>monitoring</code></p></td><td><p>Identifies monitoring namespaces, for example <code>openshift-monitoring</code>. Allowed to scrape the metrics port when monitoring is enabled</p></td></tr>
</tbody>
</table>
