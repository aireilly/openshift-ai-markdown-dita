---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Create a workbench by using the `Notebook` CRD {#api-workbench-creating}

In OpenShift AI, you can create a workbench object by using the `Notebook` Custom Resource Definition \(CRD\).

## Prerequisites

-   You have cluster administrator privileges for your OpenShift cluster.
-   You have installed the OpenShift CLI \(`oc`\) as described in the appropriate documentation for your cluster:
    -   [Installing the OpenShift CLI](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/cli_tools/openshift-cli-oc#installing-openshift-cli) for OpenShift Container Platform
    -   [Installing the OpenShift CLI](https://docs.redhat.com/en/documentation/red_hat_openshift_service_on_aws/4/html/cli_tools/openshift-cli-oc#installing-openshift-cli) for Red Hat OpenShift Service on AWS
-   You have created a project. In the example in this procedure, the project is named `my-project`.

    If you created the project by using the `oc new-project` command, label the namespace so that the project appears under the default filter on the OpenShift AI dashboard **Projects** page:

    ```terminal
    $ oc label namespace my-project opendatahub.io/dashboard=true
    ```

-   You know the URL for the image that you want to use in the workbench. The example in this procedure uses the custom image that you created in [Creating a custom image by using the `ImageStream` CRD](api-custom-image-creating.md).

## About this task

In the following procedure, you configure a `Notebook` CRD and then use it to create the `Notebook` Custom Resource \(CR\) that defines the workbench.

## Procedure

1.  In a terminal window, if you are not already logged in to your OpenShift cluster as a cluster administrator, log in as shown in the following example:

    ```
    oc login <openshift_cluster_url> -u <admin_username> -p <password>
    ```

2.  Define the `Notebook` CRD.

    1.  Create a YAML manifest file named `notebook.yaml`.

    2.  Copy the following configuration and paste it in the `notebook.yaml` file:

        **Example `Notebook`**

        ```yaml
        apiVersion: kubeflow.org/v1
        kind: Notebook
        metadata:
          annotations:
            notebooks.opendatahub.io/inject-oauth: 'true'
            opendatahub.io/image-display-name: My Custom Notebook
            notebooks.opendatahub.io/oauth-logout-url: 'https://<dashboard_URL>/projects/my-project?notebookLogout=my-workbench'
            opendatahub.io/accelerator-name: ''
            openshift.io/description: ''
            openshift.io/display-name: My Workbench
            notebooks.opendatahub.io/last-image-selection: 'my-custom-notebook:1.0'
            notebooks.kubeflow.org/last_activity_check_timestamp: '2024-07-30T20:43:25Z'
            notebooks.opendatahub.io/last-size-selection: Small
            opendatahub.io/username: 'kube:admin'
            notebooks.kubeflow.org/last-activity: '2024-07-30T20:27:25Z'
            opendatahub.io/connections: 'my-project/my-s3-connection'
            opendatahub.io/connections: 'my-project/my-uri-connection'
            opendatahub.io/connections: 'my-project/my-oci-connection'
          name: my-workbench
          namespace: my-project
          labels:
            kueue.x-k8s.io/queue-name: <local-queue-name>
        spec:
          template:
            spec:
              affinity: {}
              containers:
                - resources:
                    limits:
                      cpu: '2'
                      memory: 8Gi
                    requests:
                      cpu: '1'
                      memory: 8Gi
                  readinessProbe:
                    failureThreshold: 3
                    httpGet:
                      path: /notebook/my-project/my-workbench/api
                      port: notebook-port
                      scheme: HTTP
                    initialDelaySeconds: 10
                    periodSeconds: 5
                    successThreshold: 1
                    timeoutSeconds: 1
                  name: my-workbench
                  livenessProbe:
                    failureThreshold: 3
                    httpGet:
                      path: /notebook/my-project/my-workbench/api
                      port: notebook-port
                      scheme: HTTP
                    initialDelaySeconds: 10
                    periodSeconds: 5
                    successThreshold: 1
                    timeoutSeconds: 1
                  env:
                    - name: NOTEBOOK_ARGS
                      value: |-
                        --ServerApp.port=8888
                        --ServerApp.token=''
                        --ServerApp.password=''
                        --ServerApp.base_url=/notebook/my-project/my-workbench
                        --ServerApp.quit_button=False
                        --ServerApp.tornado_settings={"user":"<user>","hub_host":"<dashboard_URL>", "hub_prefix":"/projects/my-project"}
                    - name: JUPYTER_IMAGE
                      value: 'image-registry.openshift-image-registry.svc:5000/redhat-ods-applications/my-custom-notebook:1.0'
                    - name: PIP_CERT
                      value: /etc/pki/tls/custom-certs/ca-bundle.crt
                    - name: REQUESTS_CA_BUNDLE
                      value: /etc/pki/tls/custom-certs/ca-bundle.crt
                    - name: SSL_CERT_FILE
                      value: /etc/pki/tls/custom-certs/ca-bundle.crt
                    - name: PIPELINES_SSL_SA_CERTS
                      value: /etc/pki/tls/custom-certs/ca-bundle.crt
                    - name: GIT_SSL_CAINFO
                      value: /etc/pki/tls/custom-certs/ca-bundle.crt
                  ports:
                    - containerPort: 8888
                      name: notebook-port
                      protocol: TCP
                  imagePullPolicy: Always
                  volumeMounts:
                    - mountPath: /opt/app-root/src
                      name: my-workbench
                    - mountPath: /dev/shm
                      name: shm
                    - mountPath: /etc/pki/tls/custom-certs/ca-bundle.crt
                      name: trusted-ca
                      readOnly: true
                      subPath: ca-bundle.crt
                  image: 'image-registry.openshift-image-registry.svc:5000/redhat-ods-applications/my-custom-notebook:1.0'
                  workingDir: /opt/app-root/src
              enableServiceLinks: false
              volumes:
                - name: my-workbench
                  persistentVolumeClaim:
                    claimName: my-workbench
                - emptyDir:
                    medium: Memory
                  name: shm
                - configMap:
                    items:
                      - key: ca-bundle.crt
                        path: ca-bundle.crt
                    name: workbench-trusted-ca-bundle
                    optional: true
                  name: trusted-ca
        ```

        The example YAML file includes the following information:

        Where:

        -   `notebooks.opendatahub.io/inject-oauth` - The `inject-oauth` annotation instructs the Notebook controller to automatically inject the `oauth-proxy` sidecar container, create the required `ServiceAccount`, and provision the OAuth configuration and TLS secrets. Do not include these resources manually in the YAML.
        -   `opendatahub.io/image-display-name` - The `Notebook` image name is visible in the OpenShift AI dashboard. In this example, the image name is `My custom notebook`. Optionally, you can name the image according to your use case.
        -   `openshift.io/description` - An optional description of the workbench.
        -   `openshift.io/display-name` - The workbench name that is displayed in the OpenShift AI dashboard. In this example, the display name is `My Workbench`.
        -   `name` - The name for the workbench. In this example, the workbench name is `my-workbench`.
        -   `namespace` - The project for the workbench. In this example, the project name is `my-project`.
        -   `kueue.x-k8s.io/queue-name` - To queue your workbench \(Notebook\) Pods and manage their resources, add the `kueue.x-k8s.io/queue-name` label to the `spec.template.metadata.labels` of the `Notebook` CR. Set the value to the name of an existing `LocalQueue` in your project. This is required only if your project is enabled for Kueue.
        -   `resources` - The deployment size for the container. You can set `limits` and `requests` values for CPU and memory.
        -   `env` - Environment variables for configuring values, for example, for Jupyter Notebook arguments and SSL/TLS certificates.
        -   `image` - The `Notebook` image. In this example, `image-registry.openshift-image-registry.svc:5000/redhat-ods-applications/my-custom-notebook:1.0` is the `Notebook` image. You can select the image version based on the packages included in the image.
3.  Edit the `notebooks.opendatahub.io/oauth-logout-url` field, annotated as **\(1\)** in the following example. Replace `my-project` with the name of the project that you created.

    **Example `Notebook`**

    ```yaml
    apiVersion: kubeflow.org/v1
    kind: Notebook
    metadata:
      annotations:
        ...
        notebooks.opendatahub.io/oauth-logout-url: '<dashboard_URL>/projects/my-project?notebookLogout=my-workbench' ①
        ...
    ```

4.  Edit the `value` field of the `JUPYTER_IMAGE` environment variable, annotated as **\(1\)** in the following example. Replace the image URL with the URL of the custom image that you created.

    **Example `Notebook`**

    ```yaml
    apiVersion: kubeflow.org/v1
    kind: Notebook
    metadata:
      annotations:
      ...
    spec:
      template:
        spec:
          affinity: {}
          containers:
          ...
          - resources:
          ...
          env:
          ...
          - name: JUPYTER_IMAGE
            value: 'image-registry.openshift-image-registry.svc:5000/redhat-ods-applications/my-custom-notebook:1.0' ①
    ```

5.  Edit the `image` field, annotated as **\(1\)** in the following example. Replace the image URL with the URL of the custom image that you created.

    **Example `Notebook`**

    ```yaml
    apiVersion: kubeflow.org/v1
    kind: Notebook
    metadata:
      annotations:
      ...
    spec:
      template:
        spec:
          affinity: {}
          containers:
          ...
          - resources:
          ...
          env:
          ...
          ports:
          ..
          imagePullPolicy: Always
          volumeMounts:
          ...
          image: 'image-registry.openshift-image-registry.svc:5000/redhat-ods-applications/my-custom-notebook:1.0' ①
          workingDir: /opt/app-root/src
          ...
    ```

6.  To create the `Notebook` CR, run the following command, where the `Notebook` CRD YAML manifest filename is `notebook.yaml`.

    ```terminal
    oc create -f notebook.yaml
    ```


## Verification

-   To verify that the workbench was successfully created, run the following command, replacing `my-project` with the name of the project where you created the `Notebook` CR.

    ```terminal
    oc describe notebook -n my-project
    ```

    You should see output similar to the following example:

    **Example output**

    ```yaml
    Name:         my-workbench
    Namespace:    my-project
    Labels:       <none>
    Annotations:  notebooks.kubeflow.org/last-activity: 2024-07-30T20:27:25Z
                  notebooks.kubeflow.org/last_activity_check_timestamp: 2024-07-30T20:43:25Z
                  notebooks.opendatahub.io/inject-oauth: true
                  notebooks.opendatahub.io/last-image-selection: my-custom-notebook:1.0
                  notebooks.opendatahub.io/last-size-selection: Small
                  notebooks.opendatahub.io/oauth-logout-url:
                    <dashboard_URL>/projects/my-project?notebookLogout=my-workbench
                  opendatahub.io/accelerator-name:
                  opendatahub.io/image-display-name: My Custom Notebook
                  opendatahub.io/username: kube:admin
                  openshift.io/description:
                  openshift.io/display-name: My Workbench
    API Version:  kubeflow.org/v1
    Kind:         Notebook
    Metadata:
      Creation Timestamp:  2025-03-06T13:27:25Z
      Generation:          1
      Resource Version:    42316914
      UID:                 89f4....9e9-7c48-4f53-9397-05c....d21a
    Spec:
      Template:
        Spec:
          Affinity:
          Containers:
            Env:
              Name:   NOTEBOOK_ARGS
              Value:  --ServerApp.port=8888
    --ServerApp.token=''
    --ServerApp.password=''
    --ServerApp.base_url=/notebook/my-project/my-workbench
    --ServerApp.quit_button=False
    --ServerApp.tornado_settings={"user":"kube-3aadmin","hub_host":"<dashboard_URL>", "hub_prefix":"/projects/my-project"}
              Name:             JUPYTER_IMAGE
              Value:            image-registry.openshift-image-registry.svc:5000/redhat-ods-applications/my-custom-notebook:1.0
              Name:             PIP_CERT
              Value:            /etc/pki/tls/custom-certs/ca-bundle.crt
              Name:             REQUESTS_CA_BUNDLE
              Value:            /etc/pki/tls/custom-certs/ca-bundle.crt
              Name:             SSL_CERT_FILE
              Value:            /etc/pki/tls/custom-certs/ca-bundle.crt
              Name:             PIPELINES_SSL_SA_CERTS
              Value:            /etc/pki/tls/custom-certs/ca-bundle.crt
              Name:             GIT_SSL_CAINFO
              Value:            /etc/pki/tls/custom-certs/ca-bundle.crt
            Image:              image-registry.openshift-image-registry.svc:5000/redhat-ods-applications/my-custom-notebook:1.0
            Image Pull Policy:  Always
            Liveness Probe:
              Failure Threshold:  3
              Http Get:
                Path:                 /notebook/my-project/my-workbench/api
                Port:                 notebook-port
                Scheme:               HTTP
              Initial Delay Seconds:  10
              Period Seconds:         5
              Success Threshold:      1
              Timeout Seconds:        1
            Name:                     my-workbench
            Ports:
              Container Port:  8888
              Name:            notebook-port
              Protocol:        TCP
            Readiness Probe:
              Failure Threshold:  3
              Http Get:
                Path:                 /notebook/my-project/my-workbench/api
                Port:                 notebook-port
                Scheme:               HTTP
              Initial Delay Seconds:  10
              Period Seconds:         5
              Success Threshold:      1
              Timeout Seconds:        1
            Resources:
              Limits:
                Cpu:     2
                Memory:  8Gi
              Requests:
                Cpu:     1
                Memory:  8Gi
            Volume Mounts:
              Mount Path:  /opt/app-root/src
              Name:        my-workbench
              Mount Path:  /dev/shm
              Name:        shm
              Mount Path:  /etc/pki/tls/custom-certs/ca-bundle.crt
              Name:        trusted-ca
              Read Only:   true
              Sub Path:    ca-bundle.crt
            Working Dir:   /opt/app-root/src
            Args:
              --provider=openshift
    ```
