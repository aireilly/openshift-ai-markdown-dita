---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Deploy a Qdrant vector database {#deploying-a-qdrant-vector-database}

You can connect OGX in OpenShift AI to an existing Qdrant instance or deploy a Qdrant vector database in your OpenShift project. For development or evaluation purposes, you can deploy Qdrant by creating Kubernetes resources in the OpenShift web console.

## Prerequisites

-   You have installed OpenShift 4.19 or later.
-   You have permission to create resources in a project.
-   A StorageClass is available that can provision a PersistentVolume for the PersistentVolumeClaim used by this deployment.

    !!! note
        This example uses a single PersistentVolumeClaim. If your cluster uses dynamic provisioning, the StorageClass provisions the required PersistentVolume automatically.

-   Optional: You have an API key for Qdrant authentication. If your Qdrant instance does not require authentication, remove the Secret and the `QDRANTSERVICEAPI_KEY` environment variable from the deployment example.

## Procedure

1.  Log in to the OpenShift web console.

2.  From the **Project** list, select the project where you want to deploy Qdrant.

3.  Click **Import YAML**.

4.  Paste the following YAML:

    !!! important
        This example deploys a standalone Qdrant service for development or evaluation. For production deployments, review and adapt the configuration to meet your organization’s security, availability, backup, and lifecycle requirements.

    ```yaml
    apiVersion: v1
    kind: Secret
    metadata:
      name: <qdrant_credentials_secret>
    type: Opaque
    stringData:
      QDRANT_API_KEY: "<api_key>"
    
    ---
    apiVersion: v1
    kind: PersistentVolumeClaim
    metadata:
      name: <qdrant_pvc>
    spec:
      accessModes:
      - ReadWriteOnce
      resources:
        requests:
          storage: <storage_size>
    
    ---
    apiVersion: apps/v1
    kind: Deployment
    metadata:
      name: <qdrant_deployment>
    spec:
      replicas: 1
      selector:
        matchLabels:
          app: <qdrant_app_label>
      template:
        metadata:
          labels:
            app: <qdrant_app_label>
        spec:
          containers:
          - name: qdrant
            image: qdrant/qdrant:v1.12.0
            ports:
            - name: http
              containerPort: 6333
            - name: grpc
              containerPort: 6334
            env:
            - name: QDRANT__SERVICE__API_KEY
              valueFrom:
                secretKeyRef:
                  name: <qdrant_credentials_secret>
                  key: QDRANT_API_KEY
            volumeMounts:
            - name: qdrant-storage
              mountPath: /qdrant/storage
            - name: qdrant-storage
              mountPath: /qdrant/snapshots
              subPath: snapshots
            readinessProbe:
              httpGet:
                path: /readyz
                port: 6333
              initialDelaySeconds: 5
              periodSeconds: 10
            livenessProbe:
              httpGet:
                path: /healthz
                port: 6333
              initialDelaySeconds: 10
              periodSeconds: 20
          volumes:
          - name: qdrant-storage
            persistentVolumeClaim:
              claimName: <qdrant_pvc>
    
    ---
    apiVersion: v1
    kind: Service
    metadata:
      name: <qdrant_service>
    spec:
      selector:
        app: <qdrant_app_label>
      ports:
      - name: http
        port: 6333
        targetPort: 6333
      - name: grpc
        port: 6334
        targetPort: 6334
      type: ClusterIP
    ```

    !!! note
        If your Qdrant instance does not require authentication, remove the Secret and the `QDRANTSERVICEAPI_KEY` environment variable from the Deployment configuration.

5.  Replace the placeholder values as follows:

    -   `<qdrant_credentials_secret>`: A name for the Secret that stores the Qdrant API key, for example `qdrant-credentials`.
    -   `<api_key>`: An API key for authenticating with Qdrant. If authentication is not required, remove the Secret and the `QDRANTSERVICEAPI_KEY` environment variable from the Deployment.
    -   `<qdrant_pvc>`: A name for the PersistentVolumeClaim, for example `qdrant-pvc`.
    -   `<storage_size>`: The storage capacity to request, for example `10Gi`.
    -   `<qdrant_deployment>`: A name for the Deployment, for example `qdrant`.
    -   `<qdrant_app_label>`: A label for the application, for example `qdrant`.
    -   `<qdrant_service>`: A name for the Service, for example `qdrant-service`.
6.  Click **Create**.


## Verification

-   The Qdrant Service is present in the project and exposes ports `6333` \(HTTP\) and `6334` \(gRPC\). You can confirm this on the **Networking** → **Services** page in the OpenShift web console.
-   The Qdrant pod reaches the **Running** state. You can confirm this on the **Workloads** → **Pods** page in the OpenShift web console.

!!! note
    This verification confirms only that Qdrant is deployed and reachable within the project. To use this Qdrant instance with OGX, configure the Qdrant provider in a `OGXServer`.
