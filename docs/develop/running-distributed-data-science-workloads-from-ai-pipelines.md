---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Run distributed data science workloads from AI pipelines {#running-distributed-data-science-workloads-from-ai-pipelines}

To run a distributed workload from a pipeline, you must first update the pipeline to include a link to your Ray cluster image.

## Prerequisites

-   You can access a data science cluster that is configured to run distributed workloads as described in [Managing distributed workloads](../administer/managing-distributed-workloads.md).
-   You can access the following software from your data science cluster:
    -   A Ray cluster image that is compatible with your hardware architecture
    -   The data sets and models to be used by the workload
    -   The Python dependencies for the workload, either in a Ray image or in your own Python Package Index \(PyPI\) server
-   You can access a project that contains a workbench, and the workbench is running a default workbench image that contains the CodeFlare SDK, for example, the **Standard Data Science** workbench. For information about projects and workbenches, see [Working on projects](header-rhoai-3-set-up-your-development-environment.md).
-   You have administrator access for the project.
    -   If you created the project, you automatically have administrator access.
    -   If you did not create the project, your cluster administrator must give you administrator access.
-   You have access to S3-compatible object storage.
-   You have logged in to Red Hat OpenShift AI.

## Procedure

1.  Create a connection to connect the object storage to your project, as described in [Add a connection to your project](adding-a-connection-to-your-project.md).

2.  Configure a pipeline server to use the connection, as described in [Configuring a pipeline server](configuring-a-pipeline-server.dita).

3.  Create the pipeline as follows:

    1.  Install the `kfp` Python package, which is required for all pipelines:

        ```bash
        $ pip install kfp
        ```

    2.  Install any other dependencies that are required for your pipeline.

    3.  Build your AI pipeline in Python code.

        For example, create a file named `compile_example.py` with the following content.

        ```Python
        from kfp import dsl
        
        
        @dsl.component(
            base_image="registry.redhat.io/ubi9/python-311:latest",
            packages_to_install=['codeflare-sdk']
        )
        
        
        def ray_fn():
           import ray
           from codeflare_sdk import Cluster, ClusterConfiguration
        
           cluster = Cluster(
               ClusterConfiguration(
                   namespace="my_project",
                   name="raytest",
                   num_workers=1,
                   head_cpu_requests="500m",
                   head_cpu_limits="500m",
                   worker_memory_requests=1,
                   worker_memory_limits=1,
                   worker_extended_resource_requests={"nvidia.com/gpu": 1},
                   image="quay.io/modh/ray:2.47.1-py311-cu121",
                   local_queue="local_queue_name",
               )
           )
        
        
           print(cluster.status())
           cluster.apply()
           print(cluster.status())
           print(cluster.details())
        
        
           ray_dashboard_uri = cluster.cluster_dashboard_uri()
           ray_cluster_uri = cluster.cluster_uri()
           print(ray_dashboard_uri, ray_cluster_uri)
        
           ray.init(address=ray_cluster_uri)
           print("Ray cluster is up and running: ", ray.is_initialized())
        
        
           @ray.remote
           def train_fn():
               # complex training function
               return 100
        
        
           result = ray.get(train_fn.remote())
           assert 100 == result
           ray.shutdown()
           cluster.down()
           auth.logout()
           return result
        
        
        @dsl.pipeline(
           name="Ray Simple Example",
           description="Ray Simple Example",
        )
        
        
        def ray_integration():
           ray_fn()
        
        
        if __name__ == '__main__':
            from kfp.compiler import Compiler
            Compiler().compile(ray_integration, 'compiled-example.yaml')
        ```

        -   Imports Ray.
        -   Imports the `Cluster` and `ClusterConfiguration` packages from the CodeFlare SDK to define the cluster functions.
        -   Specifies the Ray cluster configuration: replace these example values with the values for your Ray cluster.
        -   Optional: Specifies the project where the Ray cluster is created. Replace the example value with the name of your project. If you omit this line, the Ray cluster is created in the current project.
        -   Optional: Specifies the requested accelerators for the Ray cluster \(in this example, 1 NVIDIA GPU\). If you do not use NVIDIA GPUs, replace `nvidia.com/gpu` with the correct value for your accelerator; for example, specify `amd.com/gpu` for AMD GPUs. If no accelerators are required, set the value to 0 or omit the line.
        -   Specifies the location of the Ray cluster image. The Python version in the Ray cluster image must be the same as the Python version in the workbench. If you omit this line, one of the default CUDA-compatible Ray cluster images is used, based on the Python version detected in the workbench. The default Ray images are AMD64 images, which might not work on other architectures. If you are running this code in a disconnected environment, replace the default value with the location for your environment. For information about the latest available training images and their preinstalled packages, see [Supported Configurations for 3.x](https://access.redhat.com/articles/rhoai-supported-configs-3.x).
        -   Specifies the local queue to which the Ray cluster will be submitted. If a default local queue is configured, you can omit this line.
        -   Creates a Ray cluster, waits until the Ray cluster is ready, and automatically generates the mTLS client certificates required to connect to the cluster. Mutual Transport Layer Security \(mTLS\) is enabled by default in the Ray component in OpenShift AI.
        -   Replace the example details in this section with the details for your workload.
        -   Removes the Ray cluster when your workload is finished.
        -   Replace the example name and description with the values for your workload.
        -   Compiles the Python code and saves the output in a YAML file.
    4.  Compile the Python file \(in this example, the `compile_example.py` file\):

        ```bash
        $ python compile_example.py
        ```

        This command creates a YAML file \(in this example, `compiled-example.yaml`\), which you can import in the next step.

4.  Import your AI pipeline, as described in [Importing a pipeline](importing-a-pipeline.md).

5.  Schedule the pipeline run, as described in [Scheduling a pipeline run](scheduling-a-pipeline-run.dita).

6.  When the pipeline run is complete, confirm that it is included in the list of triggered pipeline runs, as described in [Viewing the details of a pipeline run](viewing-the-details-of-a-pipeline-run.md).


## Verification

The YAML file is created and the pipeline run completes without errors.

You can view the run details, as described in [Viewing the details of a pipeline run](viewing-the-details-of-a-pipeline-run.md).

## Additional resources

-   [Working with AI pipelines](pipeline-based-ml-workflows.md)
-   [Ray Clusters documentation](https://docs.ray.io/en/latest/cluster/getting-started.html)
