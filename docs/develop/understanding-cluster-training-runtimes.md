---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# ClusterTrainingRuntime resources {#understanding-cluster-training-runtimes}

ClusterTrainingRuntimes are cluster-scoped infrastructure templates that define the distributed training environment for your training jobs. They are created by the platform administrator and are available to all projects in the cluster. They replace the per-job infrastructure configuration that was required in Training Operator v1 \(`PyTorchJob`\), where you had to specify the full pod specification, environment variables, and distributed training setup for every job.

With Kubeflow Trainer v2, your TrainJob resource references a `ClusterTrainingRuntime` through the `runtimeRef` field. The runtime handles the complexity of configuring `torchrun`, environment variables\(`MASTER_ADDR`, `MASTER_PORT`\), node coordination, and container image defaults, so you can focus on your training code and resource requirements.

Red Hat OpenShift AI provides the following pre-built ClusterTrainingRuntimes:

<table>
<thead>
<tr><th>Runtime</th><th>Description</th></tr>
</thead>
<tbody>
<tr><td><p><code>torch-distributed</code></p></td><td><p>General-purpose PyTorch distributed training with CUDA support</p></td></tr>
<tr><td><p><code>torch-distributed-rocm</code></p></td><td><p>PyTorch distributed training for AMD ROCm GPUs</p></td></tr>
<tr><td><p><code>torch-distributed-cuda128-torch29-py312</code></p></td><td><p>PyTorch 2.9 with CUDA 12.8, Python 3.12</p></td></tr>
<tr><td><p><code>training-hub</code></p></td><td><p>Training Hub runtime with built-in fine-tuning algorithms (OSFT, SFT)</p></td></tr>
<tr><td><p><code>training-hub-th05-cuda128-torch29-py312</code></p></td><td><p>Training Hub runtime with CUDA 12.8, PyTorch 2.9, Python 3.12</p></td></tr>
</tbody>
</table>
