---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Feature Store feature views command {#ref_feast-feature-views-command}

The `feast feature-views list` command displays a list of all registered feature views.

**Feature views syntax**

```bash
feast feature-views list [options]
```

**Feature views options**

`--tags <text>`
:   Filters the list by tags \(for example, `--tags 'key:value'`\). You can specify multiple tags. Items are returned only when all specified tags match.

**Feature views example command and output**

```bash
$ feast feature-views list

NAME                 ENTITIES    TYPE
driver_hourly_stats  {'driver'}  FeatureView
```
