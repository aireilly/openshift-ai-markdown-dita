---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Choosing an async transport for batch inference {#batch-inference-transport-variants}

The `LLMBatchGateway` resource requires exactly one async transport, configured under `processor.asyncConfig`. Choosing between the PostgreSQL and Redis or Valkey transports determines which backing services you must provision and how you size them.

## PostgreSQL transport {#postgresql-transport .section}

The PostgreSQL transport, configured under `processor.asyncConfig.sql`, is the transport shown in the 3.6 examples.

The queue shares the batch gateway's PostgreSQL database, so it also shares that database's durability and backups, and you do not run a separate queue service. Use the PostgreSQL transport when:

-   You want to avoid running a separate Redis or Valkey service.
-   You are integrating batch inference with Models as a Service, where the PostgreSQL transport is the preferred choice because it keeps the dependency surface to PostgreSQL only.

`processor.asyncConfig.sql.maxConnections` is optional. When you omit it, each batch gateway processor replica opens up to 8 PostgreSQL connections. This limit is separate from the async processor's own PostgreSQL connection pool, which opens up to 32 connections for each async processor. Before you provision PostgreSQL, add up the connections of every component, multiplying each component's connection limit by its replica count, and add the API server and any other applications that use the same database. Keep the total under PostgreSQL's `max_connections` setting, or connections are exhausted under load.

## Redis or Valkey transport {#redis-or-valkey-transport .section}

The Redis transport, configured under `processor.asyncConfig.redis`, requires a separate Redis or Valkey service in addition to PostgreSQL. Use the Redis transport if you already operate Redis or Valkey.

## Differences between the transports {#differences-between-the-transports .section}

Both transports order requests by deadline and support equivalent dispatch gates, for example `sql-quota` with the PostgreSQL transport in place of `redis-quota` with the Redis transport.

With the Redis transport, you can attach one gate to all queues at once. With the PostgreSQL transport, you configure gates for each queue.

## Mutually exclusive configuration {#mutually-exclusive-configuration .section}

`processor.asyncConfig.redis` and `processor.asyncConfig.sql` are mutually exclusive, and the `LLMBatchGateway` resource fails validation if you configure both or neither.

Confirm which transport the installed operator image and the pinned `llm-d-async` image support before you select the PostgreSQL transport in a new environment.

## Shared configuration {#shared-configuration .section}

Both transports share the same surrounding `asyncConfig` fields, including `inferenceGateway.url` and `queuesConfig`.

`inferenceGateway.url` sets the internal model gateway connection, `queuesConfig` entries map a model's inference pool to a queue name, `workerPools` configure dispatch workers and rate gates, and `prometheusURL` is required when a gate type reads Prometheus metrics, such as `prometheus-budget`. For the full field list, see the batch inference API reference.
