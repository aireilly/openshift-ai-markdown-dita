---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# TrainingClient API: Job-related methods {#ref-trainingclient-api-job-related-methods}

Use these methods to find job-related information.

**List all training job resources**

```
client.list_jobs(namespace="<namespace>", job_kind="PyTorchJob")
```

**Get information about a specified training job**

```
client.get_job(name="<PyTorchJob-name>", namespace="<namespace>", job_kind="PyTorchJob")
```

**Get pod names for the training job**

```
client.get_job_pod_names(name="<PyTorchJob-name>", namespace="<namespace>")
```

**Get the logs from the training job**

```
client.get_job_logs(name="<PyTorchJob-name>", namespace="<namespace>", job_kind="PyTorchJob")
```

**Delete the training job**

```
client.delete_job(name="<PyTorchJob-name>", namespace="<namespace>", job_kind="PyTorchJob")
```

!!! note
    The `train` method from the `TrainingClient` API provides a higher-level API to fine-tune LLMs with PyTorchJobs. The `train` method is Developer Preview software, and depends on the `huggingface` Python package, which you must install manually in your environment before running it. For more information about the `train` method, see the [Kubeflow documentation](https://www.kubeflow.org/docs/components/trainer/legacy-v1/user-guides/fine-tuning/).

!!! important
    Developer Preview features are not supported by Red Hat in any way and are not functionally complete or production-ready. Do not use Developer Preview features for production or business-critical workloads. Developer Preview features provide early access to functionality in advance of possible inclusion in a Red Hat product offering. Customers can use these features to test functionality and provide feedback during the development process. Developer Preview features might not have any documentation, are subject to change or removal at any time, and have received limited testing. Red Hat might provide ways to submit feedback on Developer Preview features without an associated SLA.

    For more information about the support scope of Red Hat Developer Preview features, see [Developer Preview Support Scope](https://access.redhat.com/support/offerings/devpreview/).
