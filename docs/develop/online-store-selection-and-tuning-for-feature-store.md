---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Online store selection and tuning for Feature Store {#online-store-selection-and-tuning-for-feature-store}

You can reduce feature serving latency by selecting and tuning the online store that best fits your latency budget, throughput requirements, and existing infrastructure. The online store is the single largest factor in `get_online_features()` latency.

## Online store comparison {#_online_store_comparison .section}

The following table compares the available online stores:

**Online store comparison**

<table>
<thead>
<tr><th>Store</th><th>Typical p50 latency</th><th>Asynchronous read capability</th><th>Optimal use case</th><th>Primary constraint</th></tr>
</thead>
<tbody>
<tr><td><p>Redis</p></td><td><p>&lt; 1 ms</p></td><td><p>Implemented via threadpool</p></td><td><p>Ultra-low latency, high throughput</p></td><td><p>Requires in-memory capacity for the entire data set</p></td></tr>
<tr><td><p>PostgreSQL</p></td><td><p>3-10 ms</p></td><td><p>Implemented via threadpool</p></td><td><p>Organizations that use existing PostgreSQL infrastructure</p></td><td><p>Connection pooling is mandatory for scalability</p></td></tr>
<tr><td><p>MongoDB</p></td><td><p>2-5 ms</p></td><td><p>Yes, fully asynchronous</p></td><td><p>Flexible schema, workloads that are inherently asynchronous</p></td><td><p>Requires index optimization for large data sets</p></td></tr>
<tr><td><p>Cassandra/ScyllaDB</p></td><td><p>2-5 ms</p></td><td><p>No, uses threadpool</p></td><td><p>Multi-region deployments, write-intensive applications</p></td><td><p>Requires data center-aware routing configuration</p></td></tr>
<tr><td><p>SQLite</p></td><td><p>N/A</p></td><td><p>No</p></td><td><p>Restricted to local development environments</p></td><td><p>Does not support concurrent access and is unsuitable for production</p></td></tr>
</tbody>
</table>

!!! note
    Use Redis if your p99 latency budget is under 10 ms. Use PostgreSQL with connection pooling for production deployments on OpenShift that need transactional consistency or already use PostgreSQL infrastructure.

## PostgreSQL tuning {#_postgresql_tuning .section}

You can configure the secret referenced by the `FeatureStore` custom resource \(CR\).

The following example shows how to set your YAML for PostgreSQL tuning:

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
  min_conn: 4
  max_conn: 20
  keepalives_idle: 30
  sslmode: require
```

`conn_type: pool`
:   Specifies connection pooling. Without this setting, each request opens and closes a new TCP connection, which increases latency.

`min_conn` / `max_conn`
:   Specifies the steady-state and burst connection limits. `max_conn` must not exceed PostgreSQL `max_connections` divided by total worker processes.

`keepalives_idle`
:   Specifies the TCP keep-alive interval. Prevents idle connections from being closed by firewalls or load balancers.

`sslmode: require`
:   Requires TLS encryption. Mandatory for production deployments on OpenShift.

## Redis tuning {#_redis_tuning .section}

```yaml
online_store:
  type: redis
  connection_string: "redis-cluster.internal:6379,ssl=true"
  redis_type: redis_cluster
  key_ttl_seconds: 604800
```

`redis_type: redis_cluster`
:   Specifies horizontal partitioning across shards.

`key_ttl_seconds`
:   Specifies the expiration time for outdated feature data. This value should be set to at least double the materialization interval.

`ssl=true`
:   Specifies TLS encryption. This is mandatory for production deployments.

!!! note
    Deploy Redis in the same OpenShift namespace or network zone as the Feature Store server pods. Cross-zone Redis access adds 1-5 ms per request.

## MongoDB tuning {#_mongodb_tuning .section}

```yaml
online_store:
  type: mongodb
  connection_string: "mongodb://mongo.internal:27017"
  database_name: feast
  client_kwargs:
    maxPoolSize: 100
    minPoolSize: 10
    maxIdleTimeMS: 30000
    connectTimeoutMS: 3000
    socketTimeoutMS: 5000
```

`maxPoolSize` and `minPoolSize` manage the connection pool. Shorter `connectTimeoutMS` and `socketTimeoutMS` values improve p99 latency by failing fast on slow connections.

## Cassandra and ScyllaDB tuning {#_cassandra_and_scylladb_tuning .section}

```yaml
online_store:
  type: cassandra
  hosts:
    - cassandra-0.internal
    - cassandra-1.internal
  keyspace: feast
  read_concurrency: 100
  write_concurrency: 100
  request_timeout: 10
  load_balancing:
    load_balancing_policy: DCAwareRoundRobinPolicy
    local_dc: datacenter1
```

`read_concurrency`
:   Specifies max concurrent read operations. Default: 100. Increase for high fan-out workloads.

`write_concurrency`
:   Specifies max concurrent write operations during materialization. Default: 100.

`request_timeout`
:   Specifies per-request timeout in seconds. Lower values improve p99 latency.

`load_balancing.local_dc`
:   Specifies the local data center name to reduce cross-data center latency.
