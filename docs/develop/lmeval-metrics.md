---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# LM-Eval metrics {#lmeval-metrics}

Use LM-Eval metrics to track functions and outputs of your LM-Eval deployment and understand how your model is working. Metrics are included as standard in your LM-Eval deployment.

**LM-Eval metrics**

<table>
<thead>
<tr><th>Metric</th><th>Labels</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p><code>trustyai_eval</code></p></td><td><ul><li><p><code>eval_job_namespace</code>: namespace into which the evaluation job was deployed</p></li><li><p><code>framework</code>: the evaluation framework used by the job, for example <code>lm-evaluation-harness</code></p></li><li><p><code>model_type</code>: the model type being evaluated, for example <code>local-chat-completions</code></p></li><li><p><code>task</code>: the evaluation task being performed, for example <code>mmlu</code></p></li></ul></td><td><p>Tracks the total number of LM-Eval jobs that have been deployed into the cluster, grouped by attributes of the job.</p></td></tr>
</tbody>
</table>
