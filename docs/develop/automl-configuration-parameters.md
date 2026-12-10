---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# AutoML run presets and limits {#automl-configuration-parameters}

Compare AutoML run presets, resource requests, training sample budgets, and task limits before configuring a run.

For large tabular input, the preset limits the retained training sample. These budgets describe samples, not source-file size limits or memory requirements.

<table>
<thead>
<tr><th>Run preset</th><th>Supported tasks</th><th>Pipeline value</th><th>Pipeline resource request</th><th>Tabular training sample budget</th></tr>
</thead>
<tbody>
<tr><td><p>Faster, the default</p></td><td><p>All tasks</p></td><td><p><code>speed</code></p></td><td><p>4 vCPU and 16 GiB memory</p></td><td><p>Up to 100 MiB</p></td></tr>
<tr><td><p>Better quality</p></td><td><p>All tasks</p></td><td><p><code>balanced</code></p></td><td><p>8 vCPU and 32 GiB memory</p></td><td><p>Up to 1 GiB</p></td></tr>
<tr><td><p>Best quality</p></td><td><p>All tasks</p></td><td><p><code>quality</code></p></td><td><p>16 vCPU and 64 GiB memory</p></td><td><p>Up to 10 GiB</p></td></tr>
</tbody>
</table>

The dashboard does not currently expose the **Best quality** preset for time-series forecasting. To use the `quality` preset for a time-series task, create the run through AI Pipelines.

A larger preset can use more resources and take longer. It does not guarantee a better model or training on every source row.

<table>
<thead>
<tr><th>Setting</th><th>Default or limit</th></tr>
</thead>
<tbody>
<tr><td><p>Dashboard upload</p></td><td><p>One CSV file of up to 32 MiB. Larger tabular inputs can be selected from S3-compatible storage and use preset-based sampling.</p></td></tr>
<tr><td><p>Top models to consider</p></td><td><p>Leading candidates to refit after selection. Default: 3. Range: 1 to 10 for classification and regression; 1 to 7 for time series forecasting.</p></td></tr>
<tr><td><p>Prediction length</p></td><td><p>For time series forecasting in the dashboard, 1 to 100 future time steps.</p></td></tr>
</tbody>
</table>

Separate test data has different loading budgets and schema requirements. See [Create an AutoML run with separate test data](configure-automl-test-data-in-ai-pipelines.dita).

To change the input, prediction task, or optimization settings after submission, create a new run.

## Additional resources

-   [Create an AutoML optimization run](creating-automl-optimization-run.md)
-   [Prepare training data for AutoML](prepare-automl-training-data.md)
-   [AutoML metrics and model diagnostics](automl-evaluation-metrics.md)
