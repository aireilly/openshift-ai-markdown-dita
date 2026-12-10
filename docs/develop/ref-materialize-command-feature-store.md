---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Feature Store materialize command {#ref_feast-materialize-command-feature-store}

Use the `feast materialize` command to load data from feature views into the online store for a specific time range.

**Materialize syntax**

```
$ feast materialize [options] <start_date><end_date>
```

**Options**

`--disable-event-timestamp`
:   Materializes all available data using the current date and time as the event timestamp. This flag is useful when the source data lacks event timestamp columns.

`-v <feature_view_name>`
:   Limits materialization to a specific feature view.

**Materialize data within a time range**

The following command materializes data between two ISO 8601 timestamps:

```
$ feast materialize 2020-01-01T00:00:00 2022-01-01T00:00:00
```

**Materialize example output**

```text
Materializing 1 feature views from 2020-01-01 to 2022-01-01

driver_hourly_stats:
100%|██████████████████████████| 5/5 [00:00<00:00, 5949.37it/s]
```

**Materialize without timestamps**

The following command uses the current date and time for the event timestamp:

```
$ feast materialize --disable-event-timestamp
```

**Materialize a specific feature view**

The following command materializes the `driver_hourly_stats` feature view for a specific time range:

```
$ feast materialize -v driver_hourly_stats 2020-01-01T00:00:00 2022-01-01T00:00:00
```

The following command materializes the `driver_hourly_stats` feature view without event timestamps:

```
$ feast materialize --disable-event-timestamp -v driver_hourly_stats
```
