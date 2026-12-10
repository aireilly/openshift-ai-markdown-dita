---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Pipeline run scheduling with cron jobs {#scheduling-a-pipeline-run-using-a-cron-job}

You can use a cron job to schedule a pipeline run to execute at a specific time. Cron jobs are useful for creating periodic and recurring tasks, and can also schedule individual tasks for a specific time, such as if you want to schedule a run for a low activity period.

To successfully execute runs in OpenShift AI, you must use the supported format.

The following examples show the correct format:

<table>
<thead>
<tr><th>Run occurrence</th><th>Cron format</th></tr>
</thead>
<tbody>
<tr><td><p>Every five minutes</p></td><td><p>@every 5m</p></td></tr>
<tr><td><p>Every 10 minutes</p></td><td><p>0 */10 * * * *</p></td></tr>
<tr><td><p>Daily at 16:16 UTC</p></td><td><p>0 16 16 * * *</p></td></tr>
<tr><td><p>Daily every quarter of the hour</p></td><td><p>0 0,15,30,45 * * * *</p></td></tr>
<tr><td><p>On Monday and Tuesday at 15:40 UTC</p></td><td><p>0 40 15 * * MON,TUE</p></td></tr>
</tbody>
</table>

## Additional resources

-   [Cron Expression Format](https://pkg.go.dev/github.com/robfig/cron#hdr-CRON_Expression_Format)
