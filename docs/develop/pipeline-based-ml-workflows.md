---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# **Standardize and automate ML workflows with pipelines** {#pipeline-based-ml-workflows}

When you want to build and manage AI pipelines for ML workflows, you can configure pipeline servers, define pipelines, and manage pipeline versions, so that you can standardize and automate your machine learning workflow.

As a data scientist, you can enhance your projects on OpenShift AI by building portable machine learning \(ML\) workflows with AI pipelines, using Docker containers. This enables you to standardize and automate machine learning workflows to enable you to develop and deploy your data science models.

For example, the steps in a machine learning workflow might include items such as data extraction, data processing, feature extraction, model training, model validation, and model serving. Automating these activities enables your organization to develop a continuous process of retraining and updating a model based on newly received data. This can help address challenges related to building an integrated machine learning deployment and continuously operating it in production.

You can also use the Elyra JupyterLab extension to create and run AI pipelines within JupyterLab. For more information, see *Design JupyterLab pipelines with a visual editor*.

To use an AI pipeline in OpenShift AI, you need the following components:

-   **Pipeline server**: A server that is attached to your project and hosts your AI pipeline.
-   **Pipeline**: A pipeline defines the configuration of your machine learning workflow and the relationship between each component in the workflow.
    -   Pipeline code: A definition of your pipeline in a YAML file.
    -   Pipeline graph: A graphical illustration of the steps executed in a pipeline run and the relationship between them.
-   **Pipeline experiment**: A workspace where you can try different configurations of your pipelines. You can use experiments to organize your runs into logical groups.
    -   Archived pipeline experiment: An archived pipeline experiment.
    -   Pipeline artifact: An output artifact produced by a pipeline component.
    -   Pipeline execution: The execution of a task in a pipeline.
-   **Pipeline run**: An execution of your pipeline.
    -   Active run: A pipeline run that is executing, or stopped.
    -   Scheduled run: A pipeline run that is scheduled to execute at least once.
    -   Archived run: An archived pipeline run.

This feature is based on Kubeflow Pipelines 2.0. Use the latest Kubeflow Pipelines 2.0 SDK to build your pipeline in Python code. After you have built your pipeline, use the SDK to compile it into an Intermediate Representation \(IR\) YAML file. The OpenShift AI user interface enables you to track and manage pipelines, experiments, and pipeline runs. To view a record of previously executed, scheduled, and archived runs, you can go to **Develop &amp; train** &gt; **Pipelines** → **Runs**, or you can select an experiment from the **Develop &amp; train** → **Experiments** page to access all of its pipeline runs. You can manage incremental changes to pipelines in OpenShift AI by using versioning. This allows you to develop and deploy pipelines iteratively, preserving a record of your changes.

You can store your pipeline artifacts in an S3-compatible object storage bucket so that you do not consume local storage. To do this, you must first configure write access to your S3 bucket on your storage account.

## Additional resources

-   [Design JupyterLab pipelines with a visual editor](jupyterlab-pipeline-editor.ditamap)
