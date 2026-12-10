---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Configure S3 storage for LM-Eval {#setting-up-lmeval-s3-support}

Learn how to set up S3 support for your LM-Eval service.

## Prerequisites

-   You have logged in to Red Hat OpenShift AI.
-   Your cluster administrator has installed OpenShift AI and enabled the TrustyAI service for the project where the models are deployed.
-   You have a namespace that contains an S3-compatible storage service and bucket.
-   You have created an `LMEvalJob` that references the S3 bucket containing your model and dataset.
-   You have an S3 bucket that contains the model files and the dataset\(s\) to be evaluated.

## Procedure

1.  Create a Kubernetes Secret containing your S3 connection details:

    ```
    apiVersion: v1
    kind: Secret
    metadata:
        name: "s3-secret"
        namespace: test
        labels:
            opendatahub.io/dashboard: "true"
            opendatahub.io/managed: "true"
        annotations:
            opendatahub.io/connection-type: s3
            openshift.io/display-name: "S3 Data Connection - LMEval"
    data:
        AWS_ACCESS_KEY_ID: BASE64_ENCODED_ACCESS_KEY  # Replace with your key
        AWS_SECRET_ACCESS_KEY: BASE64_ENCODED_SECRET_KEY  # Replace with your key
        AWS_S3_BUCKET: BASE64_ENCODED_BUCKET_NAME  # Replace with your bucket name
        AWS_S3_ENDPOINT: BASE64_ENCODED_ENDPOINT  # Replace with your endpoint URL (for example,  https://s3.amazonaws.com)
        AWS_DEFAULT_REGION: BASE64_ENCODED_REGION  # Replace with your region
    type: Opaque
    ```

    !!! note
        All values must be `base64` encoded. For example: `echo -n "my-bucket" | base64`

2.  Deploy the `LMEvalJob` CR that references the S3 bucket containing your model and dataset:

    ```
    apiVersion: trustyai.opendatahub.io/v1alpha1
    kind: LMEvalJob
    metadata:
        name: evaljob-sample
    spec:
        allowOnline: false
        model: hf  # Model type (HuggingFace in this example)
        modelArgs:
            - name: pretrained
              value: /opt/app-root/src/hf_home/flan  # Path where model is mounted in container
        taskList:
            taskNames:
                - arc_easy  # The evaluation task to run
        logSamples: true
        offline:
            storage:
                s3:
                    accessKeyId:
                        name: s3-secret
                        key: AWS_ACCESS_KEY_ID
                    secretAccessKey:
                        name: s3-secret
                        key: AWS_SECRET_ACCESS_KEY
                    bucket:
                        name: s3-secret
                        key: AWS_S3_BUCKET
                    endpoint:
                        name: s3-secret
                        key: AWS_S3_ENDPOINT
                    region:
                        name: s3-secret
                        key: AWS_DEFAULT_REGION
                    path: ""  # Optional subfolder within bucket
                    verifySSL: false
    ```

    !!! important
        ```
        The `LMEvalJob` will copy all the files from the specified bucket/path. If your bucket contains many files and you only want to use a subset, set the `path` field to the specific sub-folder containing the files that you require. For example use `path: "my-models/"`.
        ```

3.  Set up a secure connection using SSL.

    1.  Create a ConfigMap object with your CA certificate:

        ```
        apiVersion: v1
        kind: ConfigMap
        metadata:
          name: s3-ca-cert
          namespace: test
          annotations:
            service.beta.openshift.io/inject-cabundle: "true"  # For injection
        data: {}  # OpenShift will inject the service CA bundle
        # Or add your custom CA:
        # data:
        #   ca.crt: |-
        #     -----BEGIN CERTIFICATE-----
        #     ...your CA certificate content...
        #     -----END CERTIFICATE-----
        ```

    2.  Update the `LMEvalJob` to use SSL verification:

        ```
        apiVersion: trustyai.opendatahub.io/v1alpha1
        kind: LMEvalJob
        metadata:
            name: evaljob-sample
        spec:
            # ... same as above ...
            offline:
                storage:
                    s3:
                        # ... same as above ...
                        verifySSL: true  # Enable SSL verification
                        caBundle:
                            name: s3-ca-cert  # ConfigMap name containing your CA
                            key: service-ca.crt  # Key in ConfigMap containing the certificate
        ```


## Verification

1.  After deploying the `LMEvalJob`, open the `kubectl` command-line and enter this command to check its status: `kubectl logs -n test job/evaljob-sample -n test`
2.  View the logs with the `kubectl` command `kubectl logs -n test job/<job-name>` to make sure it has functioned correctly.
3.  The results are displayed in the logs after the evaluation is completed.
