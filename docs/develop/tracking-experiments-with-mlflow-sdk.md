---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Track experiments with MLflow SDK {#tracking-experiments-with-mlflow-sdk}

Use the MLflow software development kit \(SDK\) to log and track machine learning experiments. With the SDK, you can record parameters, metrics, and artifacts to a centralized tracking server for later analysis.

## Prerequisites

-   You have installed the MLflow SDK version 3.11 or later.
-   You have access to a Red Hat OpenShift AI data science project that has MLflow permissions configured.
-   You have configured a tracking URI and authentication. For more information, see [MLflow Kubernetes Authentication](https://mlflow.org/docs/latest/self-hosting/security/kubernetes/). .Procedure
    1.  In your notebook, log experiments, parameters, metrics, and artifacts by using the MLflow SDK:

        When the kubernetes-namespaced authentication plugin is configured, the tracking URI and workspace are resolved automatically.

        ```python
        import random
        import time
        import mlflow
        
        mlflow.set_experiment("demo-experiment")
        
        with mlflow.start_run(run_name="demo-run"):
            mlflow.log_param("model_type", "baseline")
            mlflow.log_param("feature_count", 3)
            for step in range(5):
                mlflow.log_metric("accuracy", 0.8 + random.random() * 0.2, step=step)
                mlflow.log_metric("loss", 0.5 - random.random() * 0.2, step=step)
                time.sleep(0.2)
        ```

    2.  Optional: To target a project other than the one associated with your credentials, set the workspace explicitly:

        ```python
        mlflow.set_workspace("<project-name>")
        ```


## Troubleshooting {.section .tasktroubleshooting}

If you encounter errors when using the MLflow SDK to manage experiments or artifacts, see [Troubleshooting MLflow SDK](troubleshooting-mlflow-sdk.md).
