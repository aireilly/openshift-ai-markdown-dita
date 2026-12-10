---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Add external artifacts to pipeline run workspaces {#adding-external-artifacts-to-pipeline-run-workspaces}

When using `dsl.importer` with external artifacts such as Modelcar images stored in an Open Container Initiative \(OCI\) registry, you cannot download them directly into the workspace.

## Prerequisites

-   You have configured a pipeline server in your project with workspace support enabled.
-   You can reach the external location that stores your artifacts.
-   Your pipeline server has the credentials and network access required to pull from that location.

## Procedure

1.  Define a component that copies the imported artifact to the workspace:

    ```python
    from kfp import dsl
    
    @dsl.component()
    def copy_model_to_workspace(input_model: dsl.Input[dsl.Model], workspace_path: str):
        import os
        import shutil
        shutil.copytree(input_model.path, os.path.join(workspace_path, "my-model"))
    ```

2.  Define your pipeline with workspace configuration:

    ```python
    @dsl.pipeline(
        name="modelcar-to-workspace",
        pipeline_config=dsl.PipelineConfig(
            workspace=dsl.WorkspaceConfig(size='20Gi'),
        ),
    )
    def modelcar_to_workspace_pipeline(
        oci_uri: str = "oci://registry.redhat.io/rhelai1/modelcar-granite-3.1-8b-lab-v2.2:latest",
    ):
        # Import the model from the OCI registry
        model_source = dsl.importer(
            artifact_uri=oci_uri,
            artifact_class=dsl.Model,
        )
    
        # Copy the model to the workspace
        copy_model_to_workspace(
            input_model=model_source.output,
            workspace_path=dsl.WORKSPACE_PATH_PLACEHOLDER,
        )
    ```

    -   The `pipeline_config` parameter with the workspace size is required to enable workspace support for the pipeline run.
3.  Compile and upload your pipeline to OpenShift AI.


## Verification

1.  Navigate to the **Run details** page in the OpenShift AI dashboard.
2.  Verify that the `copy_model_to_workspace` task completes successfully.
3.  Check the logs of subsequent tasks to confirm they can access the model files in the workspace \(for example, `/kfp-workspace/my-model`\).

!!! note
    The model files are copied to a subdirectory in the workspace \(in this example, `my-model`\). Subsequent pipeline tasks can access these files at the workspace mount path resolved at runtime.

## Additional resources

-   [Special Case: Importer Components](https://www.kubeflow.org/docs/components/pipelines/user-guides/components/importer-component/)
