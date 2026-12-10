---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Add a tested and verified runtime {#adding-a-tested-and-verified-runtime}

In addition to preinstalled and custom model-serving runtimes, you can also use Red Hat tested and verified model-serving runtimes to support your requirements. For more information about Red Hat tested and verified runtimes, see [Tested and verified runtimes for Red Hat OpenShift AI](https://access.redhat.com/articles/7089743).

## Prerequisites

-   You have logged in to OpenShift AI as a user with OpenShift AI administrator privileges.
-   If you are deploying the IBM Z Accelerated for NVIDIA Triton Inference Server runtime, you have access to IBM Cloud Container Registry to pull the container image. For more information about obtaining credentials to the IBM Cloud Container Registry, see [Downloading the IBM Z Accelerated for NVIDIA Triton Inference Server container image](https://github.com/IBM/ibmz-accelerated-for-nvidia-triton-inference-server?tab=readme-ov-file#container).
-   If you are deploying the IBM Power Accelerated Triton Inference Server runtime, you can access the container image from the [Triton Inference Server Quay repository](https://quay.io/repository/powercloud/tritonserver).

## About this task

You can use the Red Hat OpenShift AI dashboard to add and enable tested and verified runtimes for the model serving platform. You can then choose the runtime when you deploy a model on the model serving platform.

## Procedure

1.  From the OpenShift AI dashboard, click **Settings** → **Model resources and operations** → **Serving runtimes**.

    The **Serving runtimes** page opens and shows the model-serving runtimes that are already installed and enabled.

2.  Click **Add serving runtime**.

3.  In the **Select the model serving platforms this runtime supports** list, select **Single-model serving platform**.

4.  In the **Select the API protocol this runtime supports** list, select **REST** or **gRPC**.

5.  Click **Start from scratch**.

6.  Follow these steps to add the **IBM Power Accelerated for NVIDIA Triton Inference Server** runtime:

    1.  If you selected the **REST** API protocol, enter or paste the following YAML code directly in the embedded editor.

        ```
        apiVersion: serving.kserve.io/v1alpha1
        kind: ServingRuntime
        metadata:
          name: triton-ppc64le-runtime
          annotations:
            openshift.io/display-name: Triton Server ServingRuntime for KServe(ppc64le)
        spec:
          supportedModelFormats:
            - name: FIL
              version: "1"
              autoSelect: true
            - name: python
              version: "1"
              autoSelect: true
            - name: onnx
              version: "1"
              autoSelect: true
            - name: pytorch
              version: "1"
              autoSelect: true
          multiModel: false
          containers:
            - command:
                - tritonserver
                - --model-repository=/mnt/models
              name: kserve-container
              image: quay.io/powercloud/tritonserver:latest
              resources:
                requests:
                  cpu: 2
                  memory: 8Gi
                limits:
                  cpu: 2
                  memory: 8Gi
              ports:
                - containerPort: 8000
        ```

7.  Follow these steps to add the **IBM Z Accelerated for NVIDIA Triton Inference Server** runtime:

    1.  If you selected the **REST** API protocol, enter or paste the following YAML code directly in the embedded editor.

        ```
        apiVersion: serving.kserve.io/v1alpha1
        kind: ServingRuntime
        metadata:
          name: ibmz-triton-rest
          labels:
            opendatahub.io/dashboard: "true"
        spec:
          containers:
            - name: kserve-container
              command:
                - /bin/sh
                - -c
              args:
                - /opt/tritonserver/bin/tritonserver --model-repository=/mnt/models --http-port=8000 --grpc-port=8001 --metrics-port=8002
              image: icr.io/ibmz/ibmz-accelerated-for-nvidia-triton-inference-server:<version>
              securityContext:
                allowPrivilegeEscalation: false
                capabilities:
                  drop:
                    - ALL
                runAsNonRoot: true
                seccompProfile:
                  type: RuntimeDefault
              resources:
                limits:
                  cpu: "2"
                  memory: 4Gi
                requests:
                  cpu: "2"
                  memory: 4Gi
              ports:
                - containerPort: 8000
                  protocol: TCP
          protocolVersions:
            - v2
            - grpc-v2
          supportedModelFormats:
            - name: onnx-mlir
              version: "1"
              autoSelect: true
            - name: snapml
              version: "1"
              autoSelect: true
            - name: pytorch
              version: "1"
              autoSelect: true
        ```

    2.  If you selected the **gRPC** API protocol, enter or paste the following YAML code directly in the embedded editor.

        ```
        apiVersion: serving.kserve.io/v1alpha1
        kind: ServingRuntime
        metadata:
          name: ibmz-triton-grpc
          labels:
            opendatahub.io/dashboard: "true"
        spec:
          containers:
            - name: kserve-container
              command:
                - /bin/sh
                - -c
              args:
                - /opt/tritonserver/bin/tritonserver --model-repository=/mnt/models --grpc-port=8001 --http-port=8000 --metrics-port=8002
              image: icr.io/ibmz/ibmz-accelerated-for-nvidia-triton-inference-server:<version>
              securityContext:
                allowPrivilegeEscalation: false
                capabilities:
                  drop:
                    - ALL
                runAsNonRoot: true
                seccompProfile:
                  type: RuntimeDefault
              resources:
                limits:
                  cpu: "2"
                  memory: 4Gi
                requests:
                  cpu: "2"
                  memory: 4Gi
              ports:
                - containerPort: 8001
                  name: grpc
                  protocol: TCP
              volumeMounts:
                - mountPath: /dev/shm
                  name: shm
          protocolVersions:
            - v2
            - grpc-v2
          supportedModelFormats:
            - name: onnx-mlir
              version: "1"
              autoSelect: true
            - name: snapml
              version: "1"
              autoSelect: true
            - name: pytorch
              version: "1"
              autoSelect: true
          volumes:
            - emptyDir: null
              medium: Memory
              sizeLimit: 2Gi
              name: shm
        ```

8.  Follow these steps to add the **NVIDIA Triton Inference Server** runtime:

    1.  If you selected the **REST** API protocol, enter or paste the following YAML code directly in the embedded editor.

        ```
        apiVersion: serving.kserve.io/v1alpha1
        kind: ServingRuntime
        metadata:
          name: triton-kserve-rest
          labels:
            opendatahub.io/dashboard: "true"
        spec:
          annotations:
            prometheus.kserve.io/path: /metrics
            prometheus.kserve.io/port: "8002"
          containers:
            - args:
                - tritonserver
                - --model-store=/mnt/models
                - --grpc-port=9000
                - --http-port=8080
                - --allow-grpc=true
                - --allow-http=true
              image: nvcr.io/nvidia/tritonserver@sha256:xxxxx
              name: kserve-container
              resources:
                limits:
                  cpu: "1"
                  memory: 2Gi
                requests:
                  cpu: "1"
                  memory: 2Gi
              ports:
                - containerPort: 8080
                  protocol: TCP
          protocolVersions:
            - v2
            - grpc-v2
          supportedModelFormats:
            - autoSelect: true
              name: tensorrt
              version: "8"
            - autoSelect: true
              name: tensorflow
              version: "1"
            - autoSelect: true
              name: tensorflow
              version: "2"
            - autoSelect: true
              name: onnx
              version: "1"
            - name: pytorch
              version: "1"
            - autoSelect: true
              name: triton
              version: "2"
            - autoSelect: true
              name: xgboost
              version: "1"
            - autoSelect: true
              name: python
              version: "1"
        ```

    2.  If you selected the **gRPC** API protocol, enter or paste the following YAML code directly in the embedded editor.

        ```
        apiVersion: serving.kserve.io/v1alpha1
        kind: ServingRuntime
        metadata:
          name: triton-kserve-grpc
          labels:
            opendatahub.io/dashboard: "true"
        spec:
          annotations:
            prometheus.kserve.io/path: /metrics
            prometheus.kserve.io/port: "8002"
          containers:
            - args:
                - tritonserver
                - --model-store=/mnt/models
                - --grpc-port=9000
                - --http-port=8080
                - --allow-grpc=true
                - --allow-http=true
              image: nvcr.io/nvidia/tritonserver@sha256:xxxxx
              name: kserve-container
              ports:
                - containerPort: 9000
                  name: h2c
                  protocol: TCP
              volumeMounts:
                - mountPath: /dev/shm
                  name: shm
              resources:
                limits:
                  cpu: "1"
                  memory: 2Gi
                requests:
                  cpu: "1"
                  memory: 2Gi
          protocolVersions:
            - v2
            - grpc-v2
          supportedModelFormats:
            - autoSelect: true
              name: tensorrt
              version: "8"
            - autoSelect: true
              name: tensorflow
              version: "1"
            - autoSelect: true
              name: tensorflow
              version: "2"
            - autoSelect: true
              name: onnx
              version: "1"
            - name: pytorch
              version: "1"
            - autoSelect: true
              name: triton
              version: "2"
            - autoSelect: true
              name: xgboost
              version: "1"
            - autoSelect: true
              name: python
              version: "1"
          volumes:
            - name: shm
              emptyDir: null
                medium: Memory
                sizeLimit: 2Gi
        ```

9.  In the `metadata.name` field, make sure that the value of the runtime you are adding does not match a runtime that you have already added.

10. Optional: To use a custom display name for the runtime that you are adding, add a `metadata.annotations.openshift.io/display-name` field and specify a value, as shown in the following example:

    ```
    apiVersion: serving.kserve.io/v1alpha1
    kind: ServingRuntime
    metadata:
      name: kserve-triton
      annotations:
        openshift.io/display-name: Triton ServingRuntime
    ```

    !!! note
        If you do not configure a custom display name for your runtime, OpenShift AI shows the value of the `metadata.name` field.

11. Click **Create**.

    The **Serving runtimes** page opens and shows the updated list of runtimes that are installed. Observe that the runtime that you added is automatically enabled. The API protocol that you specified when creating the runtime is shown.

12. Optional: To edit the runtime, click the action menu \(⋮\) and select **Edit**.


## Verification

-   The model-serving runtime that you added is shown in an enabled state on the **Serving runtimes** page.

## Additional resources

-   [Tested and verified model-serving runtimes](tested-verified-runtimes.md)
