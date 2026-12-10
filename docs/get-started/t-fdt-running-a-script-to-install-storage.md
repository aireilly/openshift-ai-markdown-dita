---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Run an automated script for local object storage {#t-fdt-running-a-script-to-install-storage}

If you do not have your own S3-compatible storage or if you want to use a disposable local "Super Simple Storage Service" \(S4\) instance instead, run a script \(provided in the following procedure\) that automatically completes these tasks:

## Prerequisites

-   You must know the OpenShift resource name for your project so that you run the provided script in the correct project. To get the project’s resource name:

    In the OpenShift AI dashboard, select **Projects** and then click the **?** icon next to the project name. A text box opens with information about the project, including its resource name:

    ![Project list resource name](../images/t-fdt-ds-project-list-resource-hover.png)


## About this task

-   Creates an S4 instance in your project.
-   Creates two storage buckets in that S4 instance.
-   Generates a random user id and password for your S4 instance.
-   Creates two connections in your project, one for each bucket and both using the same credentials.
-   Installs required network policies for service mesh functionality.

!!! important
    The S4-based Object Storage that the script creates is **not** meant for production usage.

!!! note
    If you want to connect to your own storage, see [Create connections to your own S3-compatible object storage](t-fdt-creating-connections-to-storage.md).

## Procedure

1.  In the OpenShift AI dashboard, click the application launcher icon and then select the **OpenShift Console** option.

    ![OpenShift Console Link](../images/t-fdt-ds-project-ocp-link.png)

2.  In the OpenShift console, click **\+** in the top navigation bar, and then click **Import YAML**.

    ![Add resources Icon](../images/t-fdt-ocp-console-add-icon.png)

3.  Click the down arrow next to the project name, and then select your project from the list of projects. If needed, type the name of your project in the **Select project** search field.

    ![Select a project](../images/t-fdt-ocp-console-select-project.png)

4.  Verify that you selected the correct project.

    ![Selected project](../images/t-fdt-ocp-console-project-selected.png)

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
                  oc apply -f https://github.com/rh-aiservices-bu/fraud-detection/raw/main/setup/setup-s3-no-sa.yaml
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

1.  In the OpenShift console, there is a "Resources successfully created" message and a list of the following resources:
    -   `demo-setup`
    -   `demo-setup-edit`
    -   `create-s3-storage`
2.  In the OpenShift AI dashboard:
    1.  Select **Projects** and then click the name of your project, **Fraud detection**.
    2.  Click **Connections**. There are two connections listed: `My Storage` and `Pipeline Artifacts`.

        ![Connections for Fraud Detection](../images/t-fdt-ds-project-connections.png)


!!! important
    If your cluster uses self-signed certificates, your OpenShift AI administrator might need to configure a certificate authority \(CA\) to securely connect to the S3 object storage, as described in [Accessing S3-compatible object storage with self-signed certificates](../develop/accessing-s3-compatible-object-storage-with-self-signed-certificates.md) \(Self-Managed\).

## Next steps

-   Decide whether you want to complete the pipelines section of this tutorial. With OpenShift AI pipelines, you can automate the execution of your notebooks and Python code. You can run long training jobs or retrain your models on a schedule without having to manually run them in a notebook.

    If you want to complete the pipelines section of this tutorial, go to [Enable AI pipelines](t-fdt-enabling-ai-pipelines.md).

-   Decide whether you want to complete the *Distribute training with the Training Operator* section of this tutorial. In that section, you implement a distributed training job by using Kueue for managing job resources.

    If you want to complete the *Distribute training with the Training Operator* section of this tutorial, go to [Set up Kueue resource](t-fdt-setting-up-kueue-resources.md).

-   Otherwise, skip to [Create a workbench](t-fdt-creating-a-workbench.md).
