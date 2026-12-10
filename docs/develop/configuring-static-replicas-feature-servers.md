---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Configure static replicas for feature servers {#configuring-static-replicas-feature-servers}

Set a fixed number of replicas to provide high availability and load distribution with a predictable resource footprint.

## Prerequisites

-   You have cluster administrator privileges for your OpenShift cluster.
-   You have created a Feature Store instance.
-   You have configured database-backed persistence for the following enabled services:
    -   online store
    -   offline store
    -   registry

!!! important
    Do not use file-based persistence, such as SQLite, DuckDB, or `registry.db`, with multiple replicas. These backends do not support concurrent access from multiple pods.

## Procedure

1.  Scale the static replicas by running the following command:

    ```terminal
    $ oc scale featurestore/production-featurestore --replicas=3
    ```

    Alternatively, you can set the replicas in the `FeatureStore` custom resource:

    ```yaml
      apiVersion: feast.dev/v1
      kind: FeatureStore
      metadata:
        name: production-feature-store
        labels:
          feature-store-ui: enabled
      spec:
        feastProject: my_project
        replicas: 3
        services:
          onlineStore:
            persistence:
              store:
                type: postgres
                secretRef:
                  name: feature-store-data-stores
          registry:
            local:
              persistence:
                store:
                  type: sql
                  secretRef:
                    name: feature-store-data-stores
    ```
