---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Create an AutoRAG optimization run {#creating-autorag-optimization-run}

Create an AutoRAG optimization run to compare RAG patterns against your documents and evaluation questions. Select the connections, models, preset, and metric that fit your use case.

## Prerequisites

-   You have prepared a project and connection details as described in [Prepare a project for AutoRAG](prepare-autorag-project.md).
-   Your input files are available in S3-compatible storage or locally for upload.
-   You have prepared evaluation JSON as described in [Prepare evaluation data for AutoRAG](preparing-test-data-for-autorag.md).

## Procedure

1.  In the OpenShift AI dashboard, click **Gen AI studio** → **AutoRAG**.

2.  Select your project and click **Create AutoRAG optimization run**.

3.  Enter a name and, optionally, a description for the run.

4.  Select a **MaaS connection**, or add one by entering a connection name, the **Base URL**, and the **API key** supplied by your model service owner. Click **Add connection** to save a new connection, then click **Next**.

5.  In the knowledge setup, select the **S3 connection** for your input files. Browse the bucket to select files or folders, or upload local files.

    The dashboard allows you to select one file or folder. The API supports 1 to 10 input locations. The 32 MiB limit per file applies to uploads through the dashboard.

6.  Select the **Database connection** for the vector database. To add a connection, enter a connection name, select **Milvus** or **PGVector** as the database type, and enter the connection details supplied by your administrator.

    Supply a CA certificate when required for the database connection, then click **Add connection**.

7.  In **Evaluation dataset**, select or upload the evaluation JSON file. Ensure that its supporting document keys are included in the selected input locations.

8.  Select a **Run preset**:

    -   **Faster** uses a smaller search space and is the default.
    -   **Better quality** explores additional document-processing options and provides additional evaluation metrics.
9.  Select the **Optimization metric** that best represents your goal. **Overall score** is the default. The available metrics depend on the selected preset; see [AutoRAG evaluation metrics](autorag-evaluation-metrics.md).

10. Set **Maximum RAG patterns** to a value from 4 to 10. The default is 5.

11. In **Model configuration**, click **Select models** on a new run, or **Edit** after models are selected, to open **Select foundation and embedding models**. Choose at least one foundation model and one embedding model, then save the selection.

    A model cannot fill both roles in the same run. Select models that support the languages and input requirements of your use case.

12. Review the configuration and click **Create run**.

    You can monitor progress from the **AutoRAG** page. Changes to the configuration require a new optimization run.


## Verification

-   The run is displayed in the selected project and progresses through the pipeline stages.
-   After successful completion, open the run and verify that the results contain RAG patterns and evaluation scores.
-   If a pipeline step fails with HTTP 500 responses from the MaaS endpoint, ask your MaaS administrator to check the gateway access log for `ext_proc_error_gRPC_error_14` with `reset_reason: _overflow`.

    If the administrator confirms that the `ext_proc` circuit breaker rejected concurrent requests, ask the administrator to increase the MaaS tenant concurrency limits by setting the `maas.opendatahub.io/experimental-extproc-max-requests` annotation on the `MaaSTenantConfig` to a larger value. The administrator must also confirm that the payload-processing EnvoyFilter in `openshift-ingress` reflects the updated limits for `max_requests`, `max_connections`, `max_pending_requests`, and HTTP/2 `max_concurrent_streams`. After the administrator updates the gateway configuration, create a new AutoRAG optimization run.

    These steps require cluster administrator or MaaS administrator privileges.


## Troubleshooting {.section .tasktroubleshooting}

-   If model discovery fails, check the MaaS URL, API key, access permissions, and model availability with the service owner.
-   If a pipeline stage fails, follow [View pipeline step logs](https://docs.redhat.com/en/documentation/red_hat_openshift_ai_self-managed/3.6/html/working_with_ai_pipelines/working-with-pipeline-logs_ai-pipelines#viewing-pipeline-step-logs_ai-pipelines) to inspect its error. Correct the reported input, connection, or resource problem before creating another run.

## Next steps

-   [Evaluate AutoRAG results](evaluating-autorag-results.md)

## Additional resources

-   [AutoRAG run presets and limits](autorag-configuration-parameters.dita)
-   [Manage pipeline runs](https://docs.redhat.com/en/documentation/red_hat_openshift_ai_self-managed/3.6/html/working_with_ai_pipelines/managing-pipeline-runs_ai-pipelines)
