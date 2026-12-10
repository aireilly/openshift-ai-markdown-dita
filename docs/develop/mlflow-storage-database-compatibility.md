---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# MLflow storage and database compatibility {#mlflow-storage-database-compatibility}

The following table lists the MLflow storage and database configurations. The configuration settings vary according to your environment, for example production, development, or testing.

**Supported storage and database options**

<table>
<thead>
<tr><th>Storage area</th><th>Supported options</th></tr>
</thead>
<tbody>
<tr><td><p>Artifact storage</p></td><td><p>S3 compatible object storage for production. File system for development and testing.</p></td></tr>
<tr><td><p>Database</p></td><td><p>PostgreSQL for production. SQLite for development and testing.</p></td></tr>
<tr><td><p>Artifact repository plugins</p></td><td><p>S3 and file.</p></td></tr>
</tbody>
</table>
