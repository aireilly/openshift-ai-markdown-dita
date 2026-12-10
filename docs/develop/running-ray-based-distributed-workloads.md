---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Run Ray-based distributed workloads {#running-ray-based-distributed-workloads}

In OpenShift AI, you can run a Ray-based distributed workload from a Jupyter notebook or from a pipeline. After you submit a `RayJob`, you can view and monitor it from the **Training jobs** page in the OpenShift AI dashboard.

You can run Ray-based distributed workloads in a disconnected environment if you can access all of the required software from that environment. For example, you must be able to access a Ray cluster image, and the data sets and Python dependencies used by the workload, from the disconnected environment.
