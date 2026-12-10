---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Example PVC configuration {#ref-example-pvc-configuration}

When you configure the online store, offline store, or registry, you can also configure persistent volume claims \(PVCs\) as shown in the following Feature Store custom resource definition \(CRD\) example.

!!! note
    The following example code requires that you edit it with values that are specific to your use case.

```yaml
apiVersion: feast.dev/v1
kind: FeatureStore
metadata:
  name: sample-pvc-persistence
  labels:
    feature-store-ui: enabled
spec:
  feastProject: my_project
  services:
    onlineStore:   # Online store: specify an existing PVC
      persistence:
        file:
          path: online_store.db
          pvc:
            ref:
              name: online-pvc
            mountPath: /data/online
    offlineStore:   # Offline store: specify storage class and size
      persistence:
        file:
          type: duckdb
          pvc:
            create:
              storageClassName: standard
              resources:
                requests:
                  storage: 5Gi
            mountPath: /data/offline
    registry:   # Registry: operator creates PVC with defaults
      local:
        persistence:
          file:
            path: registry.db
            pvc:
              create: {}
              mountPath: /data/registry
---
apiVersion: v1
kind: PersistentVolumeClaim
metadata:
  name: online-pvc
  labels:
    feature-store-ui: enabled
spec:
  accessModes:
    - ReadWriteOnce
  resources:
    requests:
      storage: 5Gi
```

-   The online store specifies a PVC that must already exist.
-   The offline store specifies a storage class name and storage size.
-   The registry configuration specifies that the Feature Store Operator creates a PVC with default settings.
