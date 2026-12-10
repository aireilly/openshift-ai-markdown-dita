---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# JupyterLab pipeline testing, export, and deployment {#test-export-and-deploy-jupyterlab-pipelines}

Validate, run, and export pipelines that you have built in JupyterLab to move them from development prototypes to tested, shareable, and deployable artifacts.

After you build a pipeline in the JupyterLab visual editor, you must verify that it runs correctly against your data and runtime before it is ready for production or for sharing with other team members. Without a structured approach to testing and exporting, pipelines can remain untested, run with stale cached results, or require manual rework to share with others.

OpenShift AI provides controls for managing pipeline execution in JupyterLab. It helps you with the following tasks:

Verify pipeline behavior
:   Run your pipeline against a configured runtime directly from JupyterLab to confirm that each step executes as expected and produces the correct output artifacts.

Control caching for accurate results
:   Disable or configure node-level and pipeline-level caching to ensure that pipeline runs reflect current data and logic rather than returning stale cached outputs.

Prepare pipelines for deployment
:   Export your pipeline as a portable artifact that you can deploy to a pipeline server, share with team members, or schedule for recurring execution.

## How OpenShift AI supports pipeline testing and deployment {#_how_openshift_ai_supports_pipeline_testing_and_deployment .section}

The Elyra extension in JupyterLab provides a visual Pipeline Editor that connects to your pipeline server and S3-compatible storage through runtime configurations. After you build a pipeline, you can test and prepare it for deployment:

-   Control caching at the node level or pipeline level. Ensure that test runs actually re-execute steps, rather than returning outdated, cached results.
-   Run the pipeline directly from JupyterLab against a configured runtime to validate its behavior and review output artifacts.
-   Export the pipeline to a file format that is suitable for later deployment. Upload dependencies to S3-compatible storage and generate runtime-ready pipeline code.
