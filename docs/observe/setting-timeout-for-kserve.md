---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Set a timeout for KServe {#setting-timeout-for-kserve}

When deploying large models or using node autoscaling with KServe, the operation may time out before a model is deployed because the default `progress-deadline` that KNative Serving sets is 10 minutes.

## Prerequisites

-   You have namespace edit access for your OpenShift cluster.

## About this task

If a pod using KNative Serving takes longer than 10 minutes to deploy, the pod might be automatically marked as failed. This can happen if you are deploying large models that take longer than 10 minutes to pull from S3-compatible object storage or if you are using node autoscaling to reduce the consumption of GPU nodes.

To resolve this issue, you can set a custom `progress-deadline` in the KServe `InferenceService` for your application.

## Procedure

1.  Log in to the OpenShift console as a cluster administrator.

2.  Select the project where you have deployed the model.

3.  In the **Administrator** perspective, click **Home** → **Search**.

4.  From the **Resources** dropdown menu, search for `InferenceService`.

5.  Under `spec.predictor.annotations`, modify the `serving.knative.dev/progress-deadline` with the new timeout:

    ```
    apiVersion: serving.kserve.io/v1alpha1
    kind: InferenceService
    metadata:
      name: my-inference-service
    spec:
      predictor:
        annotations:
          serving.knative.dev/progress-deadline: 30m
    ```

    !!! note
        Ensure that you set the `progress-deadline` on the `spec.predictor.annotations` level, so that the KServe `InferenceService` can copy the `progress-deadline` back to the KNative Service object.
