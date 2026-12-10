---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Feature Store materialize-incremental command {#ref_feast-materialize-incremental-command}

The `feast materialize-incremental` command loads data from feature views into the online store.

The command processes data starting from one of the following points:

-   The end date of the previous materialization interval.
-   The beginning of available history \(if no previous materialization exists\).

**Materialize incremental syntax**

```bash
$ feast materialize-incremental <end_date>
```

**Materialize incremental example**

```bash
$ feast materialize-incremental 2022-01-01T00:00:00
```
