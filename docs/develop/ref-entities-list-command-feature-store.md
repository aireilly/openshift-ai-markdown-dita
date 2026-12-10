---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Feature Store entities list command {#ref_feast-entities-list-command}

The `feast entities list` command displays a list of all registered entities.

**Entities syntax**

```bash
feast entities list [options]
```

**Options**

`--tags <text>`
:   Filters the list by tags \(for example, `--tags 'key:value'`\). You can specify multiple tags. Items are returned only when all specified tags match.

**Example command and output**

```bash
$ feast entities list

NAME       DESCRIPTION    TYPE
driver_id  driver id      ValueType.INT64
```
