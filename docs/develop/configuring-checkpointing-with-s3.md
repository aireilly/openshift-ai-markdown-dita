---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Configure checkpointing with S3-compatible object storage {#configuring-checkpointing-with-s3}

Configure Kubeflow Trainer v2 to save model checkpoints to S3-compatible object storage. This approach uploads checkpoints asynchronously so that checkpoint writes do not block GPU training.

## Prerequisites

-   You have an S3-compatible object storage bucket.

## Procedure

1.  Create a data connection in the Red Hat OpenShift AI dashboard.

    1.  In the Red Hat OpenShift AI dashboard, navigate to **Data Science Projects** and select your project.

    2.  Go to the **Connections** tab.

    3.  Click **Add connection** and select **S3-compatible object storage**.

    4.  Fill in the connection details:

        <div>

        1.  Name: A descriptive name for the connection \(for example, `my-s3-checkpoint-storage`\).
        2.  Access key: Your S3 access key ID.
        3.  Secret key: Your S3 secret access key.
        4.  Endpoint: Your S3 endpoint URL \(for example, [`https://s3.amazonaws.com`](https://s3.amazonaws.com) for AWS S3, or your MinIO or Ceph endpoint\).
        5.  Region: The S3 region \(e.g., `us-east-1`\).
        6.  Bucket: The S3 bucket name.

        </div>
    5.  Click **Add connection**. This creates a Kubernetes secret in your project namespace.

    6.  Note the resource name of the connection. You can find this on the **Connections** tab.

        !!! important
            If you rename a connection after creating it, the underlying Kubernetes secret retains its original name. For example, if you create a connection named `s3-storage-connection` and later rename it to `s3-storage-connection-old`, the secret is still named s3-storage-connection.

2.  Configure the training job.

    1.  Specify the data connection resource name as `data_connection_name` in your `TransformersTrainer` configuration, as shown in the following example:

        ```python
        from kubeflow.trainer.rhai.transformers import TransformersTrainer
        
        trainer = TransformersTrainer(
            func=train_fn,
            num_nodes=2,
            resources_per_node={
                "nvidia.com/gpu": 2,
                "memory": "128Gi",
                "cpu": "8",
            },
            output_dir="s3://my-bucket/llama3-fine-tune",
            data_connection_name="my-s3-checkpoint-storage",
        )
        ```


    The SDK reads the S3 credentials from the Kubernetes secret and exposes them as environment variables to the training pods. You do not need to pass credentials in the `env` parameter.

    \+

    !!! important
        Disable SSL verification only for endpoints with self-signed certificates in non-production environments. Disabling SSL verification in production exposes training data and credentials to potential interception.
