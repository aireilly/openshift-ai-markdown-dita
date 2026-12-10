---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Enable additional capabilities with OpenShift AI {#enable-additional-capabilities-with-openshift-ai}

Extend your OpenShift AI installation with capabilities for pipeline integration, distributed computing, and hardware acceleration to support advanced AI/ML workloads.

After you install OpenShift AI with its core components, you can enable additional cluster capabilities based on your team’s workload requirements. Enabling these components addresses the following constraints:

Avoid pipeline conflicts
:   Integrate an existing Argo Workflows instance with OpenShift AI pipelines instead of running both the embedded and external instances, so your team can manage pipeline and workflow lifecycles independently.

Scale workloads across nodes
:   Enable distributed computing components so data scientists can run training jobs and data processing tasks across multiple nodes and GPUs simultaneously.

Accelerate model training and inference
:   Configure hardware accelerator support so your workloads can use GPUs and other specialized hardware for faster processing.
