---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Configure a custom PostgreSQL instance for playground RAG {#configuring-a-custom-postgresql-instance-for-playground-rag}

You can configure the connection between the Open Gen AI Experience Toolkit \(OGX\) server and a pgvector-enabled PostgreSQL instance by using environment variables. For custom PostgreSQL deployments, you create a Kubernetes Secret containing the connection credentials and reference it from the OGX server configuration.

The following table describes the environment variables that configure the `remote::pgvector``vector_io` provider.

**pgvector connection environment variables**

<table>
<thead>
<tr><th>Environment variable</th><th>Default value</th><th>Required</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p><code>PGVECTOR_HOST</code></p></td><td><p>None</p></td><td><p>Yes</p></td><td><p>Specifies the hostname or service name of the pgvector-enabled PostgreSQL instance. When this variable is set, OpenShift AI configures <code>remote::pgvector</code> as the default <code>vector_io</code> provider.</p></td></tr>
<tr><td><p><code>PGVECTOR_PORT</code></p></td><td><p><code>5432</code></p></td><td><p>No</p></td><td><p>Specifies the PostgreSQL port number.</p></td></tr>
<tr><td><p><code>PGVECTOR_DB</code></p></td><td><p><code>vectordb</code></p></td><td><p>No</p></td><td><p>Specifies the name of the PostgreSQL database for vector storage.</p></td></tr>
<tr><td><p><code>PGVECTOR_USER</code></p></td><td><p><code>vectoruser</code></p></td><td><p>No</p></td><td><p>Specifies the PostgreSQL user for vector storage connections.</p></td></tr>
<tr><td><p><code>PGVECTOR_PASSWORD_SECRET_NAME</code></p></td><td><p>None</p></td><td><p>Conditional</p></td><td><p>Specifies the name of the Kubernetes Secret that contains the pgvector password. Required for PostgreSQL instances that use password authentication. OpenShift AI injects the password from this Secret into the OGX pod environment as <code>PGVECTOR_PASSWORD</code> at runtime.</p></td></tr>
<tr><td><p><code>PGVECTOR_PASSWORD_SECRET_KEY</code></p></td><td><p><code>password</code></p></td><td><p>No</p></td><td><p>Specifies the key within the password Secret that contains the password value.</p></td></tr>
</tbody>
</table>

!!! note
    The `PGVECTOR_PASSWORD` variable is not set directly. OpenShift AI reads `PGVECTOR_PASSWORD_SECRET_NAME` and `PGVECTOR_PASSWORD_SECRET_KEY` to locate a Kubernetes Secret, then injects the password value into the OGX pod environment as `PGVECTOR_PASSWORD`. The OGX server resolves `PGVECTOR_PASSWORD` at runtime. For custom deployments, create the Secret and set `PGVECTOR_PASSWORD_SECRET_NAME` to reference it.

For playground RAG, OpenShift AI automatically generates the pgvector connection credentials and stores them in the `genai-pgvector-credentials` Secret. You do not need to set these environment variables manually.

For custom PostgreSQL deployments, you create a Secret with the required connection credentials and configure the environment variables to reference it. You must set `PGVECTOR_HOST` at a minimum to enable the `remote::pgvector` provider. For PostgreSQL instances that require password authentication, you must also set `PGVECTOR_PASSWORD_SECRET_NAME`.

The following example shows a Secret for a custom PostgreSQL deployment:

```yaml
apiVersion: v1
kind: Secret
metadata:
  name: my-pgvector-credentials
type: Opaque
stringData:
  password: <your_postgresql_password>
```

where:

`<your_postgresql_password>`
:   Specifies the password for the PostgreSQL user account that the OGX server uses to connect to your pgvector-enabled database.

After creating the Secret, you must also set at least `PGVECTOR_HOST` so that OpenShift AI can locate your PostgreSQL instance. For PostgreSQL instances that require password authentication, also set `PGVECTOR_PASSWORD_SECRET_NAME` so that OpenShift AI can inject the credentials into the OGX pod. For the complete procedure, see *Deploy a PostgreSQL instance with pgvector* in the *Configuring the Open Gen AI Experience Toolkit* guide. // TODO: Convert to xref when the target module is available.

For information about the auto-provisioned resources and their naming conventions, see [Resources created when you create a playground](resources-created-when-you-create-a-playground.md).

## Additional resources

-   [Choosing a knowledge source for playground RAG](choosing-a-knowledge-source-for-playground-rag.md)
