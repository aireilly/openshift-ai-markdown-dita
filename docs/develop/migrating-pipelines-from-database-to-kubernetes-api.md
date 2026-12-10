---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Migrate pipelines from database to Kubernetes API storage {#migrating-pipelines-from-database-to-kubernetes-api}

You can migrate existing pipelines and pipeline versions from the internal database to Kubernetes custom resources.

## Prerequisites

-   You have OpenShift AI administrator privileges or you are the project owner.
-   You have a project with a running pipeline server.
-   The pipeline server is configured with `spec.apiServer.pipelineStore: database`.
-   You have Python 3.11 installed in your local environment.
-   You have installed the OpenShift CLI \(`oc`\) as described in the appropriate documentation for your cluster:
    -   [Installing the OpenShift CLI](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/cli_tools/openshift-cli-oc#installing-openshift-cli) for OpenShift Container Platform
    -   [Installing the OpenShift CLI](https://docs.redhat.com/en/documentation/red_hat_openshift_service_on_aws/4/html/cli_tools/openshift-cli-oc#installing-openshift-cli) for Red Hat OpenShift Service on AWS

## About this task

This procedure uses a community-supported Kubeflow Pipelines migration script to export pipelines from the AI Pipelines API and generate corresponding `Pipeline` and `PipelineVersion` custom resources for import into your cluster.

!!! important
    The migration script in this procedure is maintained by the Kubeflow Pipelines community and is not supported by Red Hat. Before you use the script, review the repository and validate it in a non-production environment.

!!! warning
    The pipeline and pipeline version IDs change during migration, so existing pipeline runs do not map to the migrated pipeline version. The original ID is stored in the `pipelines.kubeflow.org/original-id` label.

## Procedure

1.  In a terminal window, log in to your OpenShift cluster by using the OpenShift CLI \(`oc`\):

    ```
    $ oc login -u <user_name>
    ```

    When prompted, enter the OpenShift server URL, connection type, and your password.

2.  Set environment variables for your project and get the pipeline API route.

    In the `export` command, replace *&lt;namespace&gt;* with the name of your project:

    ```
    echo "Setting the prerequisite variables"
    export NAMESPACE=<namespace>
    export DSPA_NAME=$(oc -n $NAMESPACE get dspa -o jsonpath='{.items[0].metadata.name}')
    export API_URL="https://$(oc -n $NAMESPACE get route "ds-pipeline-$DSPA_NAME" -o jsonpath='{.spec.host}')"
    ```

3.  Create a Python virtual environment and install the required dependencies.

    ```
    echo "Set up the Python prerequisites"
    python3.11 -m venv .venv
    ./.venv/bin/pip install kfp requests PyYAML
    ```

4.  Download and run the Kubeflow Pipelines community migration script.

    The script connects to the AI Pipelines API, exports all pipelines and versions from the specified project, and generates one YAML file per pipeline in a local `kfp-exported-pipelines/` directory. Each file includes a `Pipeline` resource followed by all associated `PipelineVersion` resources.

    1.  Run the following command:

        ```
        curl -L https://raw.githubusercontent.com/kubeflow/pipelines/refs/heads/master/tools/k8s-native/migration.py -o migration.py
        ./.venv/bin/python migration.py --skip-tls-verify --kfp-server-host $API_URL --namespace $NAMESPACE --token "$(oc whoami --show-token)"
        ```

        !!! note
            The `--skip-tls-verify` option disables certificate validation and should be used only in development environments or when connecting to a server with a self-signed certificate. In production environments, provide a valid certificate bundle instead.

            Additionally, passing the access token directly on the command line might expose it in shell history or process lists. To reduce this risk, store the token in an environment variable and reference it in your command:

            ```
            export KFP_TOKEN=$(oc whoami --show-token)
            ./.venv/bin/python migration.py --kfp-server-host $API_URL --namespace $NAMESPACE --token "$KFP_TOKEN"
            ```

            Alternatively, use a prompt with `read -s` to input the token securely at runtime.

    2.  Optional: For more information about the script, run the following command:

        ```
        ./.venv/bin/python migration.py --help
        ```

    3.  If you plan to create new or updated `PipelineVersion` custom resources after migration, you can compile your pipeline code by using the Kubeflow Pipelines SDK. For more information, see *Compiling the pipeline YAML with the Kubeflow Pipelines SDK* and *Compiling Kubernetes-native manifests with the Kubeflow Pipelines SDK*.

5.  Apply the exported Kubernetes custom resources to your cluster.

    ```
    oc apply -f ./kfp-exported-pipelines
    ```

6.  Change the pipeline server to use Kubernetes API storage.

    ```
    oc -n "$NAMESPACE" patch dspa "$DSPA_NAME" --type=merge -p '{"spec":{"apiServer":{"pipelineStore":"kubernetes"}}}'
    ```

    !!! note
        To view pipelines that were stored in the internal database and not migrated, you can temporarily change the pipeline server back to `database` storage.

        ```
        oc -n $NAMESPACE patch dspa $DSPA_NAME --type=merge -p '{"spec":{"apiServer":{"pipelineStore":"database"}}}'
        ```

7.  Repeat this procedure for each additional project that you want to migrate, changing `NAMESPACE` to the appropriate project name.

8.  Optional: Clean up the local environment.

    ```
    rm -rf .venv migration.py
    ```


## Verification

1.  Check that the `Pipeline` and `PipelineVersion` custom resources were created in your project:

    ```
    $ oc -n <namespace> get pipelines.pipelines.kubeflow.org
    $ oc -n <namespace> get pipelineversions.pipelines.kubeflow.org
    ```

2.  Verify that the pipeline server is using Kubernetes API storage:

    ```
    $ oc -n <namespace> get dspa <dspa_name> -o jsonpath='{.spec.apiServer.pipelineStore}{"\n"}'
    ```

    The command should return `kubernetes`.


<related-links>
&#10;    <link format="html" href="https://github.com/kubeflow/pipelines/blob/master/tools/k8s-native/migration.py" scope="external">&#10;      <linktext>Kubeflow Pipelines community migration script source</linktext>&#10;    </link>&#10;    <link format="html" href="https://raw.githubusercontent.com/kubeflow/pipelines/refs/heads/master/tools/k8s-native/README.md" scope="external">&#10;      <linktext>Script README and usage details</linktext>&#10;    </link>&#10;  
</related-links>
