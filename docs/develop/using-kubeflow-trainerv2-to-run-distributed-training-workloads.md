---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Distributed training with Kubeflow Trainer v2 {#using-kubeflow-trainerv2-to-run-distributed-training-workloads}

You can use Kubeflow Trainer v2 to run distributed PyTorch training workloads on Red Hat OpenShift AI. This section describes how to create a TrainJob resource by using the OpenShift Console or the OpenShift CLI \(`oc`\).

A TrainJob resource references a ClusterTrainingRuntime \(or custom TrainingRuntime\) that provides the distributed training infrastructure, so you only need to specify your training code, the number of nodes, and resource requirements.
