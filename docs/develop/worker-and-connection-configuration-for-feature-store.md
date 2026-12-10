---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Worker and connection configuration for Feature Store {#worker-and-connection-configuration-for-feature-store}

You can optimize Feature Store throughput and reduce request processing time by tuning Gunicorn workers, connection pools, and request limits. Proper configuration helps you avoid connection exhaustion during horizontal scaling and maintain stable latency under load.

## Operator custom resource configuration {#_operator_custom_resource_configuration .section}

You can configure custom resources \(CR\) for your Operator. Configure worker settings under `services.onlineStore.server.workerConfigs` in the `FeatureStore` CR.

Use the following YAML to configure your workers:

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
    onlineStore:
      server:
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
```

## Worker configuration parameters {#_worker_configuration_parameters .section}

The following table details parameters, their defaults and recommended starting values:

**Worker configuration parameters**

<table>
<thead>
<tr><th>Parameter</th><th>Default</th><th>Recommended starting value</th><th>Notes</th></tr>
</thead>
<tbody>
<tr><td><p><code>workers</code></p></td><td><p>1</p></td><td><p>2 x CPU cores + 1. Use <code>-1</code> for automatic configuration.</p></td><td><p>Each worker is an independent process. More workers increase request parallelism but use more memory. Each worker maintains its own registry cache.</p></td></tr>
<tr><td><p><code>workerConnections</code></p></td><td><p>1000</p></td><td><p>1000-2000</p></td><td><p>Maximum simultaneous connections per worker. Increase for high-concurrency workloads.</p></td></tr>
<tr><td><p><code>maxRequests</code></p></td><td><p>1000</p></td><td><p>5000-10000</p></td><td><p>Recycles a worker after processing N requests. This helps prevent gradual memory leaks.</p></td></tr>
<tr><td><p><code>maxRequestsJitter</code></p></td><td><p>50</p></td><td><p>200-500</p></td><td><p>Randomizes worker recycling to prevent simultaneous restarts and avoid a "thundering herd".</p></td></tr>
<tr><td><p><code>keepAliveTimeout</code></p></td><td><p>30</p></td><td><p>30-60</p></td><td><p>How long idle HTTP connections stay open, in seconds. Align with your load balancer’s idle timeout.</p></td></tr>
<tr><td><p><code>registryTTLSeconds</code></p></td><td><p>60</p></td><td><p>300</p></td><td><p>Defines the frequency at which the online server refreshes its registry cache.</p></td></tr>
</tbody>
</table>

!!! note
    Sizing rule: start with `workers` = 2 x vCPU \+ 1 and allocate 256-512 MB memory per worker. If p99 latency is high under load, add more workers or scale horizontally rather than increasing connections per worker.

## Connection budgeting when scaling horizontally {#_connection_budgeting_when_scaling_horizontally .section}

When you scale horizontally, every replica and every Gunicorn worker within that replica opens its own database connection pool:

```
Total connections = replicas x workers_per_pod x max_conn_per_worker
```

For example, 5 replicas x 4 workers x 20 max\_conn = 400 connections. If your PostgreSQL instance has the default `max_connections: 100`, this fails immediately.

Use the following sizing formula:

```
max_conn_per_worker = (store_max_connections x 0.7) / (replicas x workers_per_pod)
```

!!! note
    The 0.7 factor reserves 30% of the store’s capacity for other clients such as materialization jobs, `feast apply`, and monitoring.

**Connection budget example for PostgreSQL**

The following table shows how to set up your parameters:

<table>
<thead>
<tr><th>Parameter</th><th>Value</th></tr>
</thead>
<tbody>
<tr><td><p>PostgreSQL <code>max_connections</code></p></td><td><p>200</p></td></tr>
<tr><td><p>Reserved for other clients at 30%</p></td><td><p>60</p></td></tr>
<tr><td><p>Available for Feature Store</p></td><td><p>140</p></td></tr>
<tr><td><p>Replicas</p></td><td><p>5</p></td></tr>
<tr><td><p>Workers per pod</p></td><td><p>4</p></td></tr>
<tr><td><p>Maximum connections per worker</p></td><td><p>7, calculated as 140 / (5 x 4)</p></td></tr>
</tbody>
</table>

!!! important
    If you use a Horizontal Pod Autoscaler \(HPA\), configure the `max_conn` size based on the `maxReplicas` value instead of the `minReplicas` value. Under-provisioning during a scale-out causes cascading failures. These failures include the store rejecting connections, requests failing, load increases, HPA scaling up, and the store rejecting more connections.

## Connection settings by online store {#_connection_settings_by_online_store .section}

The following table lists connection settings:

<table>
<thead>
<tr><th>Store</th><th>Connection setting</th><th>Default</th><th>Server-side configuration check</th></tr>
</thead>
<tbody>
<tr><td><p>PostgreSQL</p></td><td><p><code>max_conn</code> per worker pool</p></td><td><p>10</p></td><td><p><code>max_connections</code> on the server, typically 100-500</p></td></tr>
<tr><td><p>Redis</p></td><td><p>Connections per worker</p></td><td><p>1</p></td><td><p><code>maxclients</code> on Redis, default: 10,000</p></td></tr>
<tr><td><p>MongoDB</p></td><td><p><code>maxPoolSize</code> in <code>client_kwargs</code></p></td><td><p>100</p></td><td><p><code>net.maxIncomingConnections</code></p></td></tr>
<tr><td><p>Remote</p></td><td><p><code>connection_pool_size</code> via HTTP</p></td><td><p>50</p></td><td><p>Target feature server’s worker capacity</p></td></tr>
</tbody>
</table>
