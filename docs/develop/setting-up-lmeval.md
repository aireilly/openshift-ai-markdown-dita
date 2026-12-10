---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# LM-Eval configuration and settings {#setting-up-lmeval}

LM-Eval is a service designed for evaluating large language models that has been integrated into the TrustyAI Operator.

The service is built on top of two open-source projects:

-   LM Evaluation Harness, developed by EleutherAI, that provides a comprehensive framework for evaluating language models
-   Unitxt, a tool that enhances the evaluation process with additional functionalities

The following information explains how to create an `LMEvalJob` custom resource \(CR\) to initiate an evaluation job and get the results.

**Global settings for LM-Eval**

Configurable global settings for LM-Eval services are stored in the TrustyAI operator global `ConfigMap`, named `trustyai-service-operator-config`. The global settings are located in the same namespace as the operator.

You can configure the following properties for LM-Eval:

**LM-Eval properties**

<table>
<thead>
<tr><th>Property</th><th>Default</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p><code>lmes-detect-device</code></p></td><td><p><code>true/false</code></p></td><td><p>Detect if there are GPUs available and assign a value for the <code>--device argument</code> for LM Evaluation Harness. If GPUs are available, the value is <code>cuda</code>. If there are no GPUs available, the value is <code>cpu</code>.</p></td></tr>
<tr><td><p><code>lmes-pod-image</code></p></td><td><p><code>quay.io/trustyai/ta-lmes-job:latest</code></p></td><td><p>The image for the LM-Eval job. The image contains the Python packages for LM Evaluation Harness and Unitxt.</p></td></tr>
<tr><td><p><code>lmes-driver-image</code></p></td><td><p><code>quay.io/trustyai/ta-lmes-driver:latest</code></p></td><td><p>The image for the LM-Eval driver. For detailed information about the driver, see the <code>cmd/lmes_driver</code> directory.</p></td></tr>
<tr><td><p><code>lmes-image-pull-policy</code></p></td><td><p><code>Always</code></p></td><td><p>The image-pulling policy when running the evaluation job.</p></td></tr>
<tr><td><p><code>lmes-default-batch-size</code></p></td><td><p>8</p></td><td><p>The default batch size when invoking the model inference API. Default batch size is only available for local models.</p></td></tr>
<tr><td><p><code>lmes-max-batch-size</code></p></td><td><p>24</p></td><td><p>The maximum batch size that users can specify in an evaluation job.</p></td></tr>
<tr><td><p><code>lmes-pod-checking-interval</code></p></td><td><p>10s</p></td><td><p>The interval to check the job pod for an evaluation job.</p></td></tr>
</tbody>
</table>

After updating the settings in the `ConfigMap`, restart the operator to apply the new values.
