---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Client access patterns for Feature Store {#client-access-patterns-for-feature-store}

You can select a client access pattern that balances performance, language compatibility, and operational simplicity for your inference or training workloads. Feature Store supports three access patterns, each with a different performance profile and set of tradeoffs.

The following table outlines feature serving patterns, detailing their network hop requirements and optimal use cases:

**Feature serving patterns**

<table>
<thead>
<tr><th>Pattern</th><th>Network hops</th><th>Optimal use case</th></tr>
</thead>
<tbody>
<tr><td><p>Direct REST API</p></td><td><p>Client to feature server to store</p></td><td><p>Non-Python clients with minimal client-side resource usage.</p></td></tr>
<tr><td><p>Feature Store SDK with remote store</p></td><td><p>Client to feature server to store</p></td><td><p>Python clients that need the full SDK API and centralized serving.</p></td></tr>
<tr><td><p>Feature Store SDK direct</p></td><td><p>Client to online store</p></td><td><p>Python clients with direct access to the store. Restricted to development environments.</p></td></tr>
</tbody>
</table>

## Direct REST API {#_direct_rest_api .section}

The REST API has the lowest client-side resource usage. Use this pattern for the following use cases:

-   Inference services written in Java, Go, C\+\+, or other non-Python languages.
-   Services where minimizing client-side CPU and memory is a priority.
-   Deployments behind a load balancer.

The following code example shows how to consume a REST API using CURL:

```terminal
$ curl -X POST "https://feature-store-server:6566/get-online-features" \
  -H "Content-Type: application/json" \
  -d '{
    "features": ["driver_stats:conv_rate", "driver_stats:acc_rate"],
    "entities": {"driver_id": [1001, 1002]}
  }'
```

## Feature Store software development kit with remote store {#_feature_store_software_development_kit_with_remote_store .section}

The Feature Store software development kit \(SDK\) provides libraries and APIs that you can use to define, manage, and consume machine learning features. The remote store capability stores the data in a centralized, remote location. Use this pattern for Python clients that require centralized serving and the full SDK API, including feature services, type checking, and `OnlineResponse` objects.

Configure your client-side `feature_store.yaml` to point to the feature server:

```yaml
online_store:
  type: remote
  path: https://feature-store-server.internal:6566
  connection_pool_size: 50
  connection_idle_timeout: 300
  connection_retries: 3
```

## Feature Store software development kit direct {#_feature_store_software_development_kit_direct .section}

Avoid this pattern in a typical Operator deployment. If you bypass the feature server, each client pod must open its own database connections multiplying the connection load. The feature server manages connections, worker pools, and registry caching.

## Client access pattern recommendations {#_client_access_pattern_recommendations .section}

The following table recommends patterns based on your use case:

**Recommended client access patterns**

<table>
<thead>
<tr><th>Use case</th><th>Recommended pattern</th></tr>
</thead>
<tbody>
<tr><td><p>Production inference service regardless of language</p></td><td><p>Direct REST API</p></td></tr>
<tr><td><p>Python service that needs SDK ergonomics</p></td><td><p>Feature Store SDK using a remote store</p></td></tr>
<tr><td><p>Local development or single-pod testing</p></td><td><p>Feature Store SDK direct, restricted to development environments</p></td></tr>
</tbody>
</table>
