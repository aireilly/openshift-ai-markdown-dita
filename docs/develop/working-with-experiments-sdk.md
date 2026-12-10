---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Work with experiments by using the Kubeflow Pipelines SDK {#working-with-experiments-sdk}

Use the Kubeflow Pipelines SDK to create, list, retrieve, archive, and unarchive experiments programmatically. Experiments organize and group related pipeline runs for comparison and tracking.

**Prerequisites**

-   You have installed the Kubeflow Pipelines SDK. For more information, see [Install the Kubeflow Pipelines SDK](installing-kfp-sdk.md).
-   You have authenticated the SDK client with your pipeline server. For more information, see [Authenticating the Kubeflow Pipelines SDK with a pipeline server](authenticating-kfp-sdk-with-pipeline-server.md).

## Creating an experiment {#_creating_an_experiment .section}

Create a new experiment to organize your pipeline runs into logical groups.

Use the `create_experiment` method:

```python
experiment = client.create_experiment(
    name="my-experiment",
    description="Experiment for testing pipelines",
)
```

where:

`name`
:   Specifies the name for the experiment.

`description`
:   Specifies an optional description of the experiment’s purpose.

## Listing experiments {#_listing_experiments .section}

To retrieve a list of all experiments with support for pagination and sorting, use the `list_experiments` method:

```python
# List all experiments
experiments = client.list_experiments()

for exp in experiments.experiments:
    print(f"Experiment: {exp.display_name} (ID: {exp.experiment_id})")

# List with pagination and sorting
experiments = client.list_experiments(
    page_size=20,
    sort_by='created_at desc'
)
```

where:

`page_size`
:   Specifies the maximum number of experiments to return per page. Defaults to 10.

`sort_by`
:   Specifies the field and order for sorting results. Use `created_at desc` for newest first or `name asc` for alphabetical order.

## Getting experiment details {#_getting_experiment_details .section}

-   To retrieve details for a specific experiment by ID, use the `get_experiment` method:

    ```python
    experiment = client.get_experiment(
        experiment_id=<_experiment_id_>
    )
    ```

    where:

    `experiment_id`
    :   Specifies the unique identifier of the experiment to retrieve. Replace `<experiment_id>` with your actual ID, for example: "a1b2c3d4-e5f6-7890-abcd-ef1234567890".

-   To retrieve an experiment by name:

    ```python
    experiment = client.get_experiment(
        experiment_name="my-experiment"
    )
    ```

    where:

    `experiment_name`
    :   Specifies the name of the experiment to retrieve.


## Additional resources

-   [Pipeline experiments for organized run comparison](overview-of-pipeline-experiments.md)
-   [Work with runs by using the SDK](working-with-runs-sdk.md)
-   [Kubeflow Pipelines SDK API Reference](https://kubeflow-pipelines.readthedocs.io/en/stable/source/client.html#kfp.Client.create_experiment)
