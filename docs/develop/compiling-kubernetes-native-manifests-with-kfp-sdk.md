---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Compile Kubernetes-native manifests with the Kubeflow Pipelines SDK {#compiling-kubernetes-native-manifests-with-kfp-sdk}

If your pipeline server uses the Kubernetes native API mode, you can compile your pipeline directly to Kubernetes manifests.

## Prerequisites

-   You have installed Python 3.11 or later in your local environment.
-   You have installed the Kubeflow Pipelines SDK package \(`kfp`\) version 2.14.3 or later.
-   You have a valid Python pipeline definition file.

## Procedure

1.  Save the following code as a new file named `compile.py` in your working directory.

    The example uses the `KubernetesManifestOptions` class from the `kfp.compiler.compiler_utils` module to define pipeline metadata such as the name, version, and namespace.

    **Example compile script**

    ```python
    from kfp import dsl, compiler
    from kfp.compiler.compiler_utils import KubernetesManifestOptions
    
    @dsl.pipeline(name="<pipeline_name>")
    def my_pipeline():
        pass  # define your tasks
    
    compiler.Compiler().compile(
        pipeline_func=my_pipeline,
        package_path="<output_file>.yaml",
        kubernetes_manifest_format=True,
        kubernetes_manifest_options=KubernetesManifestOptions(
            pipeline_name="<pipeline_name>",
            pipeline_version_name="<version_name>",
            namespace="<namespace>",
            include_pipeline_manifest=True,
        ),
    )
    ```

2.  Run the script to compile your pipeline and generate the Kubernetes manifests:

    ```
    $ python compile.py
    ```


## Verification

Verify that the compiled output includes the expected resources:

```yaml
apiVersion: pipelines.kubeflow.org/v2beta1
kind: Pipeline
---
apiVersion: pipelines.kubeflow.org/v2beta1
kind: PipelineVersion
spec:
  pipelineSpec: ...
  platformSpec: ...   # present when Kubernetes resource configuration is used
```

## Additional resources

-   [Compiling for Kubernetes native API mode](https://www.kubeflow.org/docs/components/pipelines/user-guides/core-functions/compile-a-pipeline/#compiling-for-kubernetes-native-api-mode)
