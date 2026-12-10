---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Options for defining a pipeline {#defining-a-pipeline}

The Kubeflow Pipelines SDK enables you to define end-to-end machine learning and AI pipelines. Use the latest Kubeflow Pipelines 2.0 SDK to build your AI pipeline in Python code.

After you have built your pipeline, use the SDK to compile it into an Intermediate Representation \(IR\) YAML file. For more information about compiling pipelines, see *Compiling the pipeline YAML with the Kubeflow Pipelines SDK* and *Compiling Kubernetes-native manifests with the Kubeflow Pipelines SDK*. Compiling to Kubernetes-native manifests is optional and applies only when your pipeline server is configured to use Kubernetes API storage. After defining the pipeline, you can import the YAML file to the OpenShift AI dashboard to enable you to configure its execution settings.

!!! important
    If you are using OpenShift AI on a cluster running in FIPS mode, any custom container images for AI pipelines must be based on UBI 9 or RHEL 9. This ensures compatibility with FIPS-approved pipeline components and prevents errors related to mismatched OpenSSL or GNU C Library \(glibc\) versions.

You can also use the Elyra JupyterLab extension to create and run AI pipelines within JupyterLab.

## Additional resources

-   [Kubeflow Pipelines 2.0 Documentation](https://www.kubeflow.org/docs/components/pipelines/)
-   [Elyra Documentation](https://elyra.readthedocs.io/en/stable/getting_started/overview.html)
