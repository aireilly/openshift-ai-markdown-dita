---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Prepare a project for AutoML {#prepare-automl-project}

Prepare project access, a pipeline server, and object storage so that AutoML can read your training data and save the models and evaluation artifacts.

## Prerequisites

-   You can access the OpenShift AI dashboard and have permission to create resources in a project.
-   Your administrator has made AutoML and AI Pipelines available. See [Dashboard configuration options](https://docs.redhat.com/en/documentation/red_hat_openshift_ai_self-managed/3.6/html/managing_resources/customizing-the-dashboard#ref-dashboard-configuration-options_dashboard).

## Procedure

1.  Create or select a project in which you have editor access.

2.  Configure a pipeline server in the project, or ask the project administrator to configure one. See [Configure a pipeline server](https://docs.redhat.com/en/documentation/red_hat_openshift_ai_self-managed/3.6/html/working_with_ai_pipelines/managing-ai-pipelines_ai-pipelines#configuring-a-pipeline-server_ai-pipelines).

    AutoML requires managed pipelines. They are enabled by default unless an administrator sets `spec.apiServer.managedPipelines.enabled` to `false` in the project’s `DataSciencePipelinesApplication` resource. If the project has opted out, ask its administrator to enable managed pipelines.

3.  Add or select an S3-compatible object storage connection that can read your training CSV. Dashboard uploads also require write access to the bucket. See [Add a connection to your project](https://docs.redhat.com/en/documentation/red_hat_openshift_ai_self-managed/3.6/html/working_on_projects/using-connections_projects#adding-a-connection-to-your-project_projects).

4.  Record which connection accesses the pipeline server’s artifact bucket. You need access to that bucket when using generated notebooks or deploying saved models. It can differ from the bucket containing training data.


## Verification

-   You can open **Develop &amp; train** → **AutoML** and select the project.
-   The project’s pipeline server is available and the training-data connection can access your CSV file.

## Next steps

-   [Prepare training data for AutoML](prepare-automl-training-data.md)

## Additional resources

-   [Create an AutoML optimization run](creating-automl-optimization-run.md)
