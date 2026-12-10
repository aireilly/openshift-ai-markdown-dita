---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Install local object storage with a script {#t-hhd-running-a-script-to-install-storage}

If you do not have your own S3-compatible storage or if you want to use a disposable local Super Simple Storage Service \(S4\) instance instead, run the script provided in the following procedure.

## Prerequisites

-   You have the OpenShift resource name for your project so you can run the script in the correct project. To find the resource name:

    In the OpenShift AI dashboard, select **Projects** and then click the **?** icon next to the project name. A text box opens with information about the project, including its resource name:

    ![Project list resource name](../images/t-hhd-ds-project-list-resource-hover.png)


## About this task

The script automatically completes these tasks:

-   Creates an S4 instance in your project.
-   Creates two storage buckets in that S4 instance.
-   Generates a random user ID and password for your S4 instance.
-   Creates two connections in your project, one for each bucket and both using the same credentials.
-   Uploads the `it_facilities_guide.pdf` file to the `data` bucket. The RAG pipeline in [Ingest documents with a pipeline](t-hhd-ingesting-documents-with-a-pipeline.md) uses this file.

!!! important
    The S4-based Object Storage that the script creates is **not** meant for production usage.

!!! note
    To connect to your own storage, see [Create connections to your own S3-compatible object storage](t-hhd-creating-connections-to-storage.md).

The following procedure describes how to run the script from the OpenShift console. If you are familiar with OpenShift and can access the cluster from the command line, you can run the script with the following command instead of completing the procedure:

```terminal
oc apply -n <your-project-name> -f https://github.com/rh-aiservices-bu/hospital-helpdesk/raw/main/setup/setup-s3-job.yaml
```

## Procedure

1.  In the OpenShift AI dashboard, click the application launcher icon and then select the **OpenShift Console** option.

    ![OpenShift Console Link](../images/t-hhd-ds-project-ocp-link.png)

2.  In the OpenShift console, click **\+** in the top navigation bar, and then click **Import YAML**.

    ![Add resources Icon](../images/t-hhd-ocp-console-add-icon.png)

3.  Click the down arrow next to the project name, and then select your project from the list of projects. If needed, type the name of your project in the **Select project** search field.

    ![Select a project](../images/t-hhd-ocp-console-select-project.png)

4.  Verify that you selected the correct project.

    ![Selected project](../images/t-hhd-ocp-console-project-selected.png)

5.  Copy the following code and paste it into the **Import YAML** editor.

    !!! note
        This code is the contents of the `setup-s3-job.yaml` file. It applies the `setup-s3-no-sa.yaml` file.

    ```yaml
    ---
    apiVersion: v1
    kind: ServiceAccount
    metadata:
      name: demo-setup
    ---
    apiVersion: rbac.authorization.k8s.io/v1
    kind: RoleBinding
    metadata:
      name: demo-setup-edit
    roleRef:
      apiGroup: rbac.authorization.k8s.io
      kind: ClusterRole
      name: edit
    subjects:
      - kind: ServiceAccount
        name: demo-setup
    ---
    apiVersion: batch/v1
    kind: Job
    metadata:
      name: create-s3-storage
    spec:
      selector: {}
      template:
        spec:
          containers:
            - args:
                - -ec
                - |-
                  echo -n 'Setting up S4 instance and connections'
                  oc apply -f https://github.com/rh-aiservices-bu/hospital-helpdesk/raw/main/setup/setup-s3-no-sa.yaml
              command:
                - /bin/bash
              image: image-registry.openshift-image-registry.svc:5000/openshift/tools:latest
              imagePullPolicy: IfNotPresent
              name: create-s3-storage
          restartPolicy: Never
          serviceAccount: demo-setup
          serviceAccountName: demo-setup
    ```

6.  Click **Create**.


## Verification

1.  In the OpenShift console, the `Resources successfully created` message appears, with a list of the following resources:
    -   `demo-setup`
    -   `demo-setup-edit`
    -   `create-s3-storage`
2.  In the OpenShift AI dashboard:
    1.  Select **Projects** and then click the name of your project, **Hospital Helpdesk**.
    2.  Click **Connections**. There are two connections listed: `Data` and `Pipeline Artifacts`.

        ![Connections for Hospital Helpdesk](../images/t-hhd-ds-project-connections.png)


!!! important
    If your cluster uses self-signed certificates, your OpenShift AI administrator might need to configure a certificate authority \(CA\) to securely connect to the S3 object storage, as described in [Accessing S3-compatible object storage with self-signed certificates](https://docs.redhat.com/en/documentation/red_hat_openshift_ai_self-managed/latest/html/installing_and_uninstalling_openshift_ai_self-managed/working-with-certificates_certs#accessing-s3-compatible-object-storage-with-self-signed-certificates_certs) \(Self-Managed\).

## Next steps

If you want to complete the pipelines section of this tutorial, which includes part of the RAG section, go to [Enable AI pipelines](t-hhd-enabling-ai-pipelines.md).

Otherwise, skip to [Get your first model running](t-hhd-get-your-first-model-running.md).
