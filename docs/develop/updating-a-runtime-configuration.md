---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Update a runtime configuration {#updating-a-runtime-configuration}

To ensure that your runtime configuration is accurate and updated, you can change the settings of an existing runtime configuration.

## Prerequisites

-   You have logged in to Red Hat OpenShift AI.
-   You have access to S3-compatible storage.
-   You have created a project that contains a workbench.
-   You have created and configured a pipeline server within the project that contains your workbench.
-   A previously created runtime configuration is available in the JupyterLab interface.
-   You have created and launched a workbench from a workbench image that contains the Elyra extension \(Standard Data Science, TensorFlow, TrustyAI, ROCm-PyTorch, ROCm-TensorFlow, or PyTorch\).

    !!! important
        The Elyra pipeline editor is available in specific workbench images only. To use Elyra, the workbench must be based on a JupyterLab image. The Elyra extension is not available in code-server or RStudio IDEs. The workbench must also be derived from the Standard Data Science image. It is not available in Minimal Python or CUDA-based workbenches. All other supported JupyterLab-based workbench images have access to the Elyra extension.


## Procedure

1.  In the left sidebar of JupyterLab, click **Runtimes** \(![The Runtimes icon](../images/jupyter-runtimes-sidebar.png)\).

2.  Hover the cursor over the runtime configuration that you want to update and click the **Edit** button \(![Edit runtime configuration](../images/jupyterlab-edit-icon.png)\).

    The **Pipelines runtime configuration** page opens.

3.  Fill in the relevant fields to update your runtime configuration.

    1.  In the **Display Name** field, update name for your runtime configuration, if applicable.

    2.  Optional: In the **Description** field, update the description of your runtime configuration, if applicable.

    3.  Optional: In the **Tags** field, click **Add Tag** to define a category for your pipeline instance. Enter a name for the tag and press Enter.

    4.  Define the credentials of your pipeline:

        <div>

        1.  In the **API Endpoint** field, update the API endpoint of your AI pipeline, if applicable. Do not specify the pipelines namespace in this field.

            !!! important
                With Elyra, you can now use a service-based URL instead of the route-based URL by including the port number. Using the service-based URL allows your AI pipeline to access the service directly.

        2.  In the **Public API endpoint** field, update the API endpoint of your AI pipeline, if applicable.
        3.  Optional: In the **User namespace** field, update the relevant user namespace to run pipelines, if applicable.
        4.  From the **Authentication Type** list, select a new authentication type required to authenticate your pipeline, if applicable.

            !!! important
                If you created a workbench directly from the **Start basic workbench** tile on the dashboard, select `EXISTING_BEARER_TOKEN` from the **Authentication Type** list.

        5.  In the **API endpoint username** field, update the user name required for the authentication type, if applicable.
        6.  In the **API endpoint password or token**, update the password or token required for the authentication type, if applicable.

            !!! important
                To obtain the pipelines API endpoint token, in the upper-right corner of the OpenShift web console, click your user name and select **Copy login command**. After you have logged in, click **Display token** and copy the value of `--token=` from the **Log in with this token** command.

        </div>

    5.  Define the connectivity information of your S3-compatible storage:

        <div>

        1.  In the **Cloud Object Storage Endpoint** field, update the endpoint of your S3-compatible storage, if applicable. For more information about Amazon s3 endpoints, see [Amazon Simple Storage Service endpoints and quotas](https://docs.aws.amazon.com/general/latest/gr/s3.html).
        2.  Optional: In the **Public Cloud Object Storage Endpoint** field, update the URL of your S3-compatible storage, if applicable.
        3.  In the **Cloud Object Storage Bucket Name** field, update the name of the bucket where your pipeline artifacts are stored, if applicable. If the bucket name does not exist, it is created automatically.
        4.  From the **Cloud Object Storage Authentication Type** list, update the authentication type required to access to your S3-compatible cloud storage, if applicable. If you use AWS S3 buckets, you must select `USER_CREDENTIALS` from the list.
        5.  Optional: In the **Cloud Object Storage Credentials Secret** field, update the secret that contains the storage user name and password, if applicable. This secret is defined in the relevant user namespace. You must save the secret on the cluster that hosts your pipeline runtime.
        6.  Optional: In the **Cloud Object Storage Username** field, update the user name to connect to your S3-compatible cloud storage, if applicable. If you use AWS S3 buckets, update your AWS Secret Access Key ID.
        7.  Optional: In the **Cloud Object Storage Password** field, update the password to connect to your S3-compatible cloud storage, if applicable. If you use AWS S3 buckets, update your AWS Secret Access Key.

        </div>
    6.  Click **Save &amp; Close**.


## Verification

-   The runtime configuration that you updated is shown on the **Runtimes** tab \(![The Runtimes icon](../images/jupyter-runtimes-sidebar.png)\) in the left sidebar of JupyterLab.
