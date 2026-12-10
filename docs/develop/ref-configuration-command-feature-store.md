---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Feature Store configuration command {#ref-configuration-command-feature-store}

The Feature Store configuration command displays the active configuration for the Feature Store environment. The output includes both user-provided and default configurations.

**Configuration example command and output**

```yaml
Feature Store configuration
project: foo
registry: data/registry.db
provider: local
online_store:
    type: sqlite
    path: data/online_store.db
offline_store:
    type: dask
entity_key_serialization_version: 3
auth:
    type: no_auth
```
