---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Materialize features with the SparkApplication batch engine {#materializing-features-with-the-sparkapplication-batch-engine}

You can trigger remote batch materialization from a workbench or notebook to load feature data into the online store by using the SparkApplication batch engine.

## Prerequisites

-   The SparkApplication batch engine is configured for your `FeatureStore` instance. For more information, see [Configure the SparkApplication batch engine](#configuring-the-sparkapplication-batch-engine_%7Bcontext%7D).
-   Feature views with data sources are defined and applied to the Feature Store.
-   You are connected to the Feature Store instance from a workbench or notebook.
-   Your workbench client `feature_store.yaml` uses a remote online store \(`online_store.type: remote`\) that points at the Feature Store server, so `store.materialize()` is handled by the server.
-   Feature Store workbench integration is configured. For more information, see [Connect Feature Store to workbenches](#feature-store-integration-with-workbenches_%7Bcontext%7D).
-   The Feast Python SDK is installed in your workbench environment.

## Procedure

1.  From your workbench or notebook, initialize the Feast `FeatureStore` client:

    ```python
    from feast import FeatureStore
    from datetime import datetime, timezone
    
    store = FeatureStore(repo_path=".")
    ```

2.  Trigger batch materialization by specifying a time range:

    ```python
    store.materialize(
        start_date=datetime(2024, 1, 1, tzinfo=timezone.utc),
        end_date=datetime(2026, 8, 1, tzinfo=timezone.utc),
    )
    ```

    where:

    `start_date`
    :   Specifies the start of the time range for feature data to materialize. Adjust this value to match the earliest timestamp in your feature data.

    `end_date`
    :   Specifies the end of the time range for feature data to materialize. Adjust this value to match the latest timestamp in your feature data.

        When the workbench client uses a remote online store \(`online_store.type: remote`\), the SDK automatically delegates materialization to the Feature Store server. By default, the call blocks until the server finishes. To return immediately after the server accepts the request, pass `run_async=True`. To override a stuck `MATERIALIZING` state, pass `force=True` together with `run_async=True`.

        !!! note
            When you call `store.materialize()`, do not pass `remote`, `wait`, `timeout`, or `poll_interval`. These parameters are not supported by the SparkApplication batch engine.

            To configure how long the Spark job can run and how frequently its status is checked, set `job_timeout_seconds` and `poll_interval_seconds` in the batch-engine `ConfigMap`.

3.  Monitor the `SparkApplication` CR status to track materialization progress:

    ```terminal
    $ oc get sparkapplication -n <spark_namespace> -w
    ```

    The `SparkApplication` progresses through the following states: `NEW`, `SUBMITTED`, `RUNNING`, and `COMPLETED`.

    Example output:

    ```
    NAME                STATE       AGE
    feast-sa-a08fc1ae   NEW         5s
    feast-sa-a08fc1ae   SUBMITTED   8s
    feast-sa-a08fc1ae   RUNNING     15s
    feast-sa-a08fc1ae   COMPLETED   2m30s
    ```

    Alternatively, view detailed status information:

    ```terminal
    $ oc describe sparkapplication <sparkapplication_name> -n <spark_namespace>
    ```


## Verification

1.  Verify that the `SparkApplication` reached `COMPLETED` status:

    ```terminal
    $ oc get sparkapplication -n <spark_namespace>
    ```

    Example output:

    ```
    NAME                STATE       AGE
    feast-sa-a08fc1ae   COMPLETED   5m
    ```

2.  Verify that materialized features are available in the online store by retrieving feature values:

    ```python
    features = store.get_online_features(
        features=[
            "<feature_view_name>:_<feature_name>_",
        ],
        entity_rows=[
            {"<entity_key>": <entity_value>},
        ],
    ).to_dict()
    
    print(features)
    ```

    The output shows non-null feature values for the specified entities.

3.  For retrieval-augmented generation use cases, verify that materialized document embeddings are retrievable from the online store:

    ```python
    embedding_features = store.get_online_features(
        features=[
            "<embedding_feature_view>:_<embedding_column>_",
        ],
        entity_rows=[
            {"<document_id_key>": <document_id_value>},
        ],
    ).to_dict()
    ```


!!! note
    After a `SparkApplication` reaches `COMPLETED` status, the online store might take a few seconds to serve the newly materialized features. If you receive empty results immediately after completion, wait a few seconds and retry the query.
