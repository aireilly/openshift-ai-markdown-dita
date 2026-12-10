---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# On-demand feature view optimization in Feature Store {#on-demand-feature-view-optimization-in-feature-store}

You can reduce serving latency caused by on-demand feature views \(ODFVs\) by selecting the right transformation mode, pre-computing features at materialization time, and pre-loading heavy resources at server startup.

## Transformation mode {#_transformation_mode .section}

Native Python mode avoids pandas processor usage and is faster for online serving. Use `mode="python"` for all production ODFVs unless the transformation requires pandas-specific operations.

The following code example shows how to use Python mode:

```python
@on_demand_feature_view(
    sources=[driver_stats_fv, request_source],
    schema=[Field(name="trip_rate", dtype=Float64)],
    mode="python",
)
def calculate_trip_rate_formal(inputs: dict[str, Any]) -> dict[str, Any]:
    return {
        "trip_rate": [
            trips / max(hours, 1)
            for trips, hours in zip(inputs["total_trips"], inputs["active_hours"])
        ]
    }
```

## Transformation mode comparison {#_transformation_mode_comparison .section}

The following table shows how mode and application scenarios affect latency:

<table>
<thead>
<tr><th>Mode</th><th>Relative latency</th><th>Application scenarios</th></tr>
</thead>
<tbody>
<tr><td><p><code>mode="python"</code></p></td><td><p>1x baseline</p></td><td><p>Ideal for production online serving with minimal processing cost.</p></td></tr>
<tr><td><p><code>mode="pandas"</code></p></td><td><p>3-10x</p></td><td><p>Restricted to offline batch retrieval. Avoid for online serving environments.</p></td></tr>
</tbody>
</table>

## Singleton mode for single-entity requests {#_singleton_mode_for_single_entity_requests .section}

When your Python ODFV processes one entity at a time, which is common in real-time inference, use `singleton=True` to avoid list wrapping and unwrapping.

The following code example shows how to use singleton mode:

```python
@on_demand_feature_view(
    sources=[driver_stats_fv, request_source],
    schema=[Field(name="trip_rate", dtype=Float64)],
    mode="python",
    singleton=True,
)
def trip_rate_singleton(inputs: dict[str, Any]) -> dict[str, Any]:
    return {"trip_rate": inputs["total_trips"] / max(inputs["active_hours"], 1)}
```

!!! note
    If you set `singleton=True`, the function accepts and returns plain scalars instead of lists. This mode requires `mode="python"`.

## Comparison of write-time and read-time transformations {#_comparison_of_write_time_and_read_time_transformations .section}

You can calculate ODFVs that do not depend on request-time data during materialization. To remove transformation latency from the serving path, set `write_to_online_store=True`.

Use the following code example to add `write_to_online_store=True` in your code:

```python
@on_demand_feature_view(
    sources=[driver_stats_fv],
    schema=[Field(name="is_high_mileage", dtype=Bool)],
    mode="python",
    write_to_online_store=True,
)
def high_mileage(inputs: dict[str, Any]) -> dict[str, Any]:
    return {"is_high_mileage": [m > 100000 for m in inputs["total_miles"]]}
```

!!! important
    Before you enable `write_to_online_store=True`, verify that your use case tolerates data staleness bounded by the materialization interval. Precomputed results reflect source feature values from the last materialization run, which creates a tradeoff between performance and consistency.

## Transformation mode recommendations for on-demand feature views {#_transformation_mode_recommendations_for_on_demand_feature_views .section}

The following table makes recommendations based on on-demand feature views:

<table>
<thead>
<tr><th>Condition</th><th>Recommendation</th></tr>
</thead>
<tbody>
<tr><td><p>The ODFV uses request-time data such as a current timestamp.</p></td><td><p>The ODFV must use read-time processing, which is the default.</p></td></tr>
<tr><td><p>The ODFV relies on features that change frequently, where data freshness is critical.</p></td><td><p>Maintain read-time processing to ensure strong consistency.</p></td></tr>
<tr><td><p>The ODFV is a pure derivation from features that change slowly.</p></td><td><p>Switch to write-time processing for lower latency.</p></td></tr>
<tr><td><p>The ODFV incurs significant computational expense such as ML inference.</p></td><td><p>Use write-time processing if you can tolerate stale data.</p></td></tr>
</tbody>
</table>

## Pre-loading heavy resources with static artifacts {#_pre_loading_heavy_resources_with_static_artifacts .section}

If your ODFV uses ML models or large lookup tables, load them once at server startup. Include `static_artifacts.py` in your feature repository.

The following code example shows how to load static artifacts:

```python
# static_artifacts.py
from fastapi import FastAPI
from typing import Any

def load_artifacts(app: FastAPI):
    from transformers import pipeline
    app.state.model = pipeline(
        "sentiment-analysis",
        model="distilbert-base-uncased-finetuned-sst-2-english"
    )
    import example_repo
    example_repo._model = app.state.model
```

The following code example shows the preloaded model inside the on-demand feature view:

```python
# example_repo.py
_model = None

@on_demand_feature_view(
    sources=[text_fv],
    schema=[Field(name="sentiment_score", dtype=Float64)],
    mode="python",
)
def sentiment(inputs: dict[str, Any]) -> dict[str, Any]:
    global _model
    return {"sentiment_score": [_model(t)[0]["score"] for t in inputs["text"]]}
```

The following code block shows how to clone your repository by using Git to apply static artifacts with your Operator:

```yaml
apiVersion: feast.dev/v1
kind: FeatureStore
metadata:
  name: my-feature-store
  labels:
    feature-store-ui: enabled
spec:
  feastProject: my_project
  feastProjectDir:
    git:
      url: https://github.com/my-org/feast-repo.git
      ref: main
```

!!! note
    For production deployments using ODFVs with heavy resources, use `feastProjectDir.git` so that `static_artifacts.py` is version-controlled and deployed automatically alongside your feature definitions.

## Best practices for transformation code {#_best_practices_for_transformation_code .section}

Avoid I/O inside the transform function
:   Network calls or file reads inside an on-demand feature view block the serving thread. Preinstall data with static artifacts, or use `write_to_online_store` to compute features offline.

Avoid constructing `DataFrames` in Python mode
:   Building a pandas `DataFrame` inside the function reintroduces pandas processing time.

Minimize allocations
:   Use list comprehensions, which are faster than `.append()` loops.

Profile with `track_metrics=True` during development
:   The `feast_feature_server_transformation_duration_seconds` metric, labeled by `odfv_name` and `mode`, shows the processing time of each on-demand feature view. Disable this configuration after profiling to remove the timer processing time.
