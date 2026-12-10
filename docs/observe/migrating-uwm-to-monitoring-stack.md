---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Migrating from CMO User Workload Monitoring to the monitoring stack {#migrating-uwm-to-monitoring-stack}

Move an existing Cluster Monitoring Operator \(CMO\) User Workload Monitoring \(UWM\) setup to the Red Hat OpenShift AI monitoring stack while preserving existing visibility.

## Prerequisites

-   The monitoring stack is deployed.

## About this task

Migrating to the monitoring stack is optional. It does not replace UWM automatically, and you can run both side by side during a transition. This procedure helps you recreate your existing UWM-based visibility on the monitoring stack before you retire UWM for your OpenShift AI workloads.

## Procedure

1.  Inventory the dashboards, alerts, and scrape configuration that currently rely on CMO UWM for your OpenShift AI workloads.

2.  Recreate equivalent dashboards and alerting by using the monitoring stack's Perses dashboards and PrometheusRules.


## Verification

Confirm that the metrics you previously viewed through CMO UWM are now visible through the monitoring stack's dashboards.
