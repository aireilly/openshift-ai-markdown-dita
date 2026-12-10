---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Feature Store production topologies {#feature-store-production-topologies}

You can select a deployment topology that matches your organization’s scale and reliability requirements. Feature Store supports three production-ready topologies on OpenShift, ranging from single-team deployments to enterprise multitenant environments with cross-team feature discovery.

## Production topology details {#_production_topology_details .section}

The following table shows topology options, their audience and characteristics:

<table>
<thead>
<tr><th>Topology</th><th>Target audience</th><th>Key characteristics</th></tr>
</thead>
<tbody>
<tr><td><p>Minimal production</p></td><td><p>Small teams, proofs of concept</p></td><td><p>Single namespace deployment, no high availability, simplified configuration</p></td></tr>
<tr><td><p>Standard production (recommended)</p></td><td><p>Majority of production workloads</p></td><td><p>High availability for registry, automatic scaling capabilities, TLS encryption, RBAC</p></td></tr>
<tr><td><p>Enterprise production</p></td><td><p>Large organizations, multitenant environments</p></td><td><p>Namespace isolation, comprehensive observability features</p></td></tr>
</tbody>
</table>

## Minimal production topology {#_minimal_production_topology .section}

This topology is appropriate for small teams with a single ML use case, proofs of concept moving to production, and low-traffic, non-critical workloads.

![Minimal production topology architecture](../images/feature-store-minimal-production-architecture.png "Minimal production topology architecture")

The following code example shows how to set the minimal topology preference:

```yaml
apiVersion: feast.dev/v1
kind: FeatureStore
metadata:
  name: minimal-production
  labels:
    feature-store-ui: enabled
spec:
  feastProject: my_project
  services:
    onlineStore:
      persistence:
        store:
          type: redis
          secretRef:
            name: feature-store-online-store
      server:
        resources:
          requests:
            cpu: 500m
            memory: 512Mi
          limits:
            cpu: "1"
            memory: 1Gi
    offlineStore:
      persistence:
        file:
          type: duckdb  # Use type: file for generic file-based; swap for S3/MinIO in production
          pvc:
            create:
              storageClassName: standard
              resources:
                requests:
                  storage: 10Gi
            mountPath: /data/offline
    registry:
      local:
        server:
          resources:
            requests:
              cpu: 250m
              memory: 256Mi
            limits:
              cpu: 500m
              memory: 512Mi
```

!!! warning
    This topology does not include high availability, automatic failover, autoscaling, TLS, or Role based access control \(RBAC\). Do not use it for multi-team or production-sensitive workloads.

## Standard production topology {#_standard_production_topology .section}

Use this topology for the following use cases:

-   Production machine learning workloads
-   High reliability
-   Transport Layer Security \(TLS\)
-   Role-based access control \(RBAC\)
-   Automated scaling capabilities

![Standard production topology architecture](../images/feature-store-architecture-standard-revised.png "Standard production topology architecture")

The configuration has the following characteristics:

-   A PostgreSQL-backed SQL registry that supports concurrent access across multiple replicas.
-   A Horizontal Pod Autoscaler \(HPA\) that manages scaling dynamically between a minimum of two replicas and a peak-load maximum. CPU utilization is the scaling metric.
-   Pod anti-affinity and zone topology spread constraints \(when scaling is enabled\).
-   A `PodDisruptionBudget` protects pods during cluster upgrades.
-   Prometheus metrics offer observability and alert rules.
-   An OpenShift route provides TLS with service-serving certificates.
-   Kubernetes RBAC enforces permissions scoped to the namespace level.

!!! note
    If you configure HPA autoscaling or `replicas > 1`, all enabled services must use database-backed persistence. The Operator rejects file-based stores such as SQLite, DuckDB, and `registry.db`.

The following code example shows how to set your YAML for standard production topology:

```yaml
apiVersion: feast.dev/v1
kind: FeatureStore
metadata:
  name: standard-production
  labels:
    feature-store-ui: enabled
spec:
  feastProject: my_project
  services:
    scaling:
      autoscaling:
        minReplicas: 2
        maxReplicas: 10
        metrics:
        - type: Resource
          resource:
            name: cpu
            target:
              type: Utilization
              averageUtilization: 70
    podDisruptionBudgets:
      maxUnavailable: 1
    onlineStore:
      persistence:
        store:
          type: redis
          secretRef:
            name: feature-store-online-store
      server:
        metrics: true
        workerConfigs:
          workers: 4
          registryTTLSeconds: 300
        resources:
          requests:
            cpu: "1"
            memory: 1Gi
          limits:
            cpu: "2"
            memory: 2Gi
    registry:
      local:
        persistence:
          store:
            type: sql
            secretRef:
              name: feature-store-registry
        server:
          resources:
            requests:
              cpu: 500m
              memory: 512Mi
            limits:
              cpu: "1"
              memory: 1Gi
```

## Enterprise production topology {#_enterprise_production_topology .section}

If you have a large organization with many machine learning \(ML\) teams, multitenant environments, or strict governance and observability requirements, you can choose from two registry architectures.

**Shared registry across namespaces architecture** You can deploy a single centralized registry server in a shared namespace to enable cross-team feature discovery and a single Feature Store user interface \(UI\). Your team’s online feature server connects to the centralized registry through the remote registry gRPC client. gRPC is a high-performance communication interface used to retrieve feature data or manage metadata from Feast servers.

![Shared registry across namespaces architecture](../images/feature-store-architecture-shared-registry.png "Shared registry across namespaces architecture")

-   A central `FeatureStore` CR in a shared namespace hosts the registry server with three replicas for high availability, backed by a shared PostgreSQL database.
-   Each team’s dedicated `FeatureStore` CR uses the central registry through `services.registry.remote`, communicating over gRPC on port 6570.
-   A single, shared Feature Store UI enables cross-team feature discovery.
-   The Feast permission system enforces tenant isolation within the shared registry.

Central registry CR for the shared infrastructure namespace:

```yaml
apiVersion: feast.dev/v1
kind: FeatureStore
metadata:
  name: central-registry
  namespace: feast-system
  labels:
    feature-store-ui: enabled
spec:
  feastProject: shared_project
  services:
    registry:
      local:
        persistence:
          store:
            type: sql
            secretRef:
              name: feature-store-registry
        server:
          resources:
            requests:
              cpu: "1"
              memory: 1Gi
            limits:
              cpu: "2"
              memory: 2Gi
```

Use this YAML example to help your team connect to the shared registry:

```yaml
apiVersion: feast.dev/v1
kind: FeatureStore
metadata:
  name: team-a-feature-store
  namespace: team-a
  labels:
    feature-store-ui: enabled
spec:
  feastProject: team_a_project
  services:
    scaling:
      autoscaling:
        minReplicas: 3
        maxReplicas: 10
        metrics:
        - type: Resource
          resource:
            name: cpu
            target:
              type: Utilization
              averageUtilization: 65
    podDisruptionBudgets:
      minAvailable: 2
    onlineStore:
      persistence:
        store:
          type: redis
          secretRef:
            name: team-a-online-store
      server:
        metrics: true
        workerConfigs:
          workers: 4
          registryTTLSeconds: 300
        resources:
          requests:
            cpu: "2"
            memory: 2Gi
          limits:
            cpu: "4"
            memory: 4Gi
    registry:
      remote:
        hostname: central-registry.feast-system.svc.cluster.local
```

**Isolated registries per namespace architecture** You can deploy a dedicated registry server and online feature server for each team in its own OpenShift project namespace. This architecture is best suited for regulatory or compliance requirements that mandate the physical separation of metadata.

-   Each team uses an independent `FeatureStore` custom resource \(CR\) with a dedicated SQL registry database.
-   Namespace isolation prevents pods from one team from accessing the database of another team.
-   Each team independently configures its online store, scaling, and materialization.

!!! note
    If you use isolated registries, the Feature Store user interface displays only your team’s features. To reuse features across teams, use the shared registry architecture.

**Isolated compared to shared registry**

<table>
<thead>
<tr><th>Aspect</th><th>Shared registry</th><th>Isolated registries</th></tr>
</thead>
<tbody>
<tr><td><p>Feature discovery</p></td><td><p>All projects visible in a single UI.</p></td><td><p>Each team sees only its own features.</p></td></tr>
<tr><td><p>Feature Store UI</p></td><td><p>A single deployment serves all teams.</p></td><td><p>Requires a separate UI for each registry.</p></td></tr>
<tr><td><p>Data isolation</p></td><td><p>Logical, using Feast permissions.</p></td><td><p>Physical, using separate databases.</p></td></tr>
<tr><td><p>Operational cost</p></td><td><p>Lower, one registry instance.</p></td><td><p>Higher, scales with number of registries.</p></td></tr>
<tr><td><p>Optimal for</p></td><td><p>Feature reuse and shared platform architecture.</p></td><td><p>Regulatory and compliance requirements.</p></td></tr>
</tbody>
</table>

## Infrastructure recommendations for OpenShift {#_infrastructure_recommendations_for_openshift .section}

**Recommended infrastructure components**

<table>
<thead>
<tr><th>Component</th><th>Recommended configuration</th><th>Alternative configuration</th><th>Notes</th></tr>
</thead>
<tbody>
<tr><td><p>Online store</p></td><td><p>Redis, self-managed or OpenShift Operator</p></td><td><p>PostgreSQL</p></td><td><p>Redis for lowest latency. PostgreSQL to reduce infrastructure footprint.</p></td></tr>
<tr><td><p>Offline store</p></td><td><p>Spark + MinIO with S3-compatible storage</p></td><td><p>PostgreSQL, Trino</p></td><td><p>Spark for large-scale workloads. PostgreSQL for simpler deployments.</p></td></tr>
<tr><td><p>Registry</p></td><td><p>PostgreSQL as SQL database</p></td><td><p> — </p></td><td><p>SQL is mandatory for production. File-based storage does not scale.</p></td></tr>
<tr><td><p>Compute engine</p></td><td><p>Spark deployed on OpenShift</p></td><td><p>Ray via KubeRay</p></td><td><p>Spark is used for large-scale materialization tasks.</p></td></tr>
<tr><td><p>Object storage</p></td><td><p>MinIO with S3-compatible storage</p></td><td><p>Ceph, NFS</p></td><td><p>S3-compatible storage is required for feature data and artifacts.</p></td></tr>
</tbody>
</table>

## Topology comparison {#_topology_comparison .section}

**Topology capability comparison**

<table>
<thead>
<tr><th>Capability</th><th>Minimal</th><th>Standard</th><th>Enterprise</th></tr>
</thead>
<tbody>
<tr><td><p>High availability</p></td><td><p>Not supported</p></td><td><p>Supported</p></td><td><p>Supported</p></td></tr>
<tr><td><p>Autoscaling</p></td><td><p>Not supported</p></td><td><p>HPA</p></td><td><p>HPA and Cluster Autoscaler</p></td></tr>
<tr><td><p>TLS</p></td><td><p>Not supported</p></td><td><p>OpenShift Route</p></td><td><p>OpenShift Route and API Gateway</p></td></tr>
<tr><td><p>RBAC</p></td><td><p>Not supported</p></td><td><p>Kubernetes RBAC</p></td><td><p>OIDC and Feast permissions</p></td></tr>
<tr><td><p>Multi-tenancy</p></td><td><p>Not supported</p></td><td><p>Not supported</p></td><td><p>Namespace-per-team isolation</p></td></tr>
<tr><td><p>Shared registry</p></td><td><p>Not applicable</p></td><td><p>Not applicable</p></td><td><p>Optional via remote access</p></td></tr>
<tr><td><p>Observability</p></td><td><p>Logs only</p></td><td><p>Prometheus metrics</p></td><td><p>Prometheus and distributed tracing</p></td></tr>
<tr><td><p>Disaster recovery</p></td><td><p>Not supported</p></td><td><p>Partial recovery capabilities</p></td><td><p>Full backup and restore</p></td></tr>
<tr><td><p>Recommended team size</p></td><td><p>1-3 members</p></td><td><p>3-15 members</p></td><td><p>15+ members</p></td></tr>
</tbody>
</table>

## Complete production custom resource with all tuning applied {#_complete_production_custom_resource_with_all_tuning_applied .section}

The following example shows you how to set your YAML for tuning purposes:

```yaml
apiVersion: feast.dev/v1
kind: FeatureStore
metadata:
  name: production-feature-store
  labels:
    feature-store-ui: enabled
spec:
  feastProject: my_project
  services:
    scaling:
      autoscaling:
        minReplicas: 2
        maxReplicas: 10
        metrics:
        - type: Resource
          resource:
            name: cpu
            target:
              type: Utilization
              averageUtilization: 70
    podDisruptionBudgets:
      maxUnavailable: 1
    onlineStore:
      server:
        metrics: true
        workerConfigs:
          workers: 4
          workerConnections: 2000
          maxRequests: 5000
          maxRequestsJitter: 500
          keepAliveTimeout: 30
          registryTTLSeconds: 300
        resources:
          requests:
            cpu: "2"
            memory: 2Gi
          limits:
            cpu: "4"
            memory: 4Gi
      persistence:
        store:
          type: postgres
          secretRef:
            name: feature-store-online-store
    registry:
      local:
        persistence:
          store:
            type: sql
            secretRef:
              name: feature-store-registry
```

Online store secret for PostgreSQL with connection pooling sized for `maxReplicas=10` and `workers=4`:

```yaml
online_store:
  type: postgres
  host: <DB_HOST>
  port: 5432
  database: feast
  db_schema: public
  user: <DB_USERNAME>
  password: <DB_PASSWORD>
  conn_type: pool
  min_conn: 2
  max_conn: 7
  keepalives_idle: 30
  sslmode: require
```

Registry secret for SQL with background thread cache:

```yaml
registry:
  registry_type: sql
  path: postgresql://<DB_USERNAME>:<DB_PASSWORD>@<DB_HOST>:5432/feast
  cache_mode: thread
  cache_ttl_seconds: 300
```

<related-links>
&#10;    <link format="html" href="https://docs.feast.dev/master/how-to-guides/online-server-performance-tuning" scope="external">&#10;      <linktext>Feast online server performance tuning</linktext>&#10;    </link>&#10;    <link format="html" href="https://docs.feast.dev/master/how-to-guides/production-deployment-topologies" scope="external">&#10;      <linktext>Feast production deployment topologies</linktext>&#10;    </link>&#10;    <link format="html" href="https://github.com/feast-dev/feast/blob/stable/infra/feast-operator/docs/api/markdown/ref.md" scope="external">&#10;      <linktext>Feast API documentation</linktext>&#10;    </link>&#10;    <link format="html" href="https://github.com/feast-dev/feast/tree/master/infra/feast-operator/config/samples" scope="external">&#10;      <linktext>Feast Operator configuration samples</linktext>&#10;    </link>&#10;    <link format="html" href="https://docs.feast.dev/reference/feature-servers/python-feature-server" scope="external">&#10;      <linktext>Python Feature Server reference</linktext>&#10;    </link>&#10;  
</related-links>
