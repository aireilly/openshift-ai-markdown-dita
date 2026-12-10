---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# CA bundle configuration reference for the OGX server {#ca-bundle-configuration-for-ogx}

Use this reference to look up the supported `subfields` of `spec.server.tlsConfig.caBundle` on a `OGXServer` custom resource \(CR\), the alternative configuration patterns, the validation rules and limits that the OGX Operator enforces, the conditions that cause CA bundle validation to fail, and the bundle path that client code can use to establish trusted TLS connections from inside the OGX server pod.

## caBundle subfields {#_cabundle_subfields .section}

The `spec.server.tlsConfig.caBundle` field accepts the following `subfields`:

`configMapName`
:   Required. The name of the source config map that contains the CA certificates.

`configMapNamespace`
:   Optional. The namespace of the source config map. If you omit this field, the OGX Operator reads the config map from the namespace of the `OGXServer` CR. Cross-namespace references require that the OGX Operator service account has read access to the source config map.

`configMapKeys`
:   Optional. A list of keys in the source config map that contain CA bundles. The OGX Operator reads every listed key and concatenates the certificates into a single bundle. If you omit this field, the OGX Operator reads only the default key, `ca-bundle.crt`. Set `configMapKeys` when the source config map holds CA data under one or more keys with names other than the default, for example, `odh-trusted-ca-bundle`, which holds CA data under both `ca-bundle.crt` and `odh-ca-bundle.crt`.

## Configuration examples {#_configuration_examples .section}

The following examples show the alternative patterns for referencing a source config map. For the best pattern, which uses the `odh-trusted-ca-bundle` config map, see the following documentation:

-   For connected environments: [Configuring a CA bundle for OGX](configuring-a-ca-bundle-for-ogx.md)
-   For disconnected environments: [Configuring a CA bundle for OGX](configuring-a-ca-bundle-for-ogx.md)

**Referencing a dedicated config map**

To use a config map that contains certificates that are specific to the OGX server, create the config map in the same namespace as the `OGXServer` CR and reference it by name. The following example references a dedicated config map that contains a single CA bundle in the default `ca-bundle.crt` key:

```yaml
apiVersion: ogx.io/v1beta1
kind: OGXServer
metadata:
  name: my-ogx
  namespace: my-ogx-namespace
spec:
  distribution:
    name: rh-dev
  workload:
    replicas: 1
  tlsConfig:
    caBundle:
      configMapName: external-llm-ca
```

\+ \* `configMapName` - Specifies the name of the dedicated config map that you created. Because no `configMapKeys` value is set, the OGX Operator reads the default key, `ca-bundle.crt`.

To create a dedicated config map, run the following command, in which `<ca-bundle-configmap>` is the name of the config map to create, `<path/to/ca-bundle.crt>` is the path to a file on your local file system that contains one or more PEM-encoded CA certificates, and `<namespace>` is the namespace that contains your `OGXServer` CR:

```
$ oc create configmap <ca-bundle-configmap> \
  --from-file=ca-bundle.crt=<path/to/ca-bundle.crt> \
  -n <namespace>
```

To include multiple CA certificates in the dedicated config map, concatenate their PEM blocks in the file before you create the config map.

**Referencing a config map in a different namespace**

To reference a config map in a namespace other than the namespace of the `OGXServer` CR, set the `configMapNamespace` field. Cross-namespace references require that the OGX Operator service account has read access to the source config map. The following example references a config map named `enterprise-ca-bundle` in the `security-system` namespace:

```yaml
spec:
  server:
    tlsConfig:
      caBundle:
        configMapName: enterprise-ca-bundle
        configMapNamespace: security-system
```

\+ \* `configMapName` - Specifies the name of the source config map. \* `configMapNamespace` - Specifies the namespace that contains the source config map.

## Validation rules {#_validation_rules .section}

The OGX Operator processes only PEM blocks of type `CERTIFICATE`. PEM blocks of other types, such as `PRIVATE KEY`, are ignored without error. Each block must parse as a valid X.509 certificate. The combined bundle must contain at least one valid `CERTIFICATE` block; if no valid certificates are found, the OGX Operator does not create the managed config map and reports a validation failure on the CR status.

## Limits {#_limits .section}

The OGX Operator enforces the following limits:

**CA bundle limits**

<table>
<thead>
<tr><th>Limit</th><th>Value</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p>Maximum bundle size</p></td><td><p>10 MB</p></td><td><p>The total size of the concatenated PEM bundle that the OGX Operator generates from the selected keys. Bundles that exceed this size are rejected.</p></td></tr>
<tr><td><p>Maximum certificate count</p></td><td><p>1000</p></td><td><p>The maximum number of valid X.509 <code>CERTIFICATE</code> blocks that the OGX Operator processes. Bundles that contain more certificates are rejected.</p></td></tr>
<tr><td><p>Accepted PEM block type</p></td><td><p><code>CERTIFICATE</code></p></td><td><p>Only PEM blocks of type <code>CERTIFICATE</code> are processed. Blocks of any other type are ignored without error.</p></td></tr>
</tbody>
</table>

The standard 1 MB Kubernetes config map size limit applies to the source config map. The 10 MB limit applies to the concatenated bundle that the OGX Operator builds from the selected keys.

## CA bundle validation failure conditions {#_ca_bundle_validation_failure_conditions .section}

When a CA bundle validation error occurs, the OGX Operator does not deploy the OGX server pod with an invalid bundle. Instead, the OGX Operator surfaces the error on the `status.conditions` field of the `OGXServer` CR.

A `OGXServer` CR publishes the following condition types:

`DeploymentReady`
:   Set to `"True"` when the OGX server deployment has been created and rolled out successfully. CA bundle validation errors cause the OGX Operator to set this condition to `"False"`, with a `message` field that describes the underlying error.

`ServiceReady`
:   Set to `"True"` when the OGX server service is available.

`HealthCheck`
:   Set to `"True"` when the OGX server passes its readiness checks.

The CR also publishes a `status.phase` field that summarizes the overall lifecycle state of the `OGXServer` instance, with values such as `Initializing`, `Ready`, and `Failed`.

The following conditions cause a CA bundle validation failure:

-   The referenced config map does not exist in the specified namespace.
-   The selected key does not exist in the source config map.
-   The selected keys do not contain any valid X.509 `CERTIFICATE` PEM blocks.
-   The concatenated bundle exceeds the 10 MB size limit.
-   The concatenated bundle contains more than 1000 certificates.
-   The OGX Operator service account does not have read access to the source config map.

After you correct the source config map or the CR reference, the OGX Operator reconciles the change automatically and updates the managed config map.

## CA bundle usage from client code {#_ca_bundle_usage_from_client_code .section}

After the OGX Operator mounts the CA bundle into the OGX server pod, the bundle is available to client code that runs inside the pod at the following path:

```
/etc/ssl/certs/ca-bundle/ca-bundle.crt
```

The OGX Operator also sets the `SSL_CERT_FILE` environment variable on the server container to point to this path. Most Python HTTP libraries, including `httpx` and `requests`, honor `SSL_CERT_FILE` automatically and use the bundle without further configuration.

If your client code uses a library that does not honor `SSL_CERT_FILE`, pass the bundle path explicitly. For example, the OGX Python client accepts a custom certificate bundle through its TLS configuration:

```python
from ogx_client import OgxClient
import httpx

http_client = httpx.Client(verify="/etc/ssl/certs/ca-bundle/ca-bundle.crt")
client = OgxClient(
    base_url="https://my-ogx.my-ogx-namespace.svc:8321",
    http_client=http_client,
)
```
