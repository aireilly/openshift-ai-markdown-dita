---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Register a model from the dashboard {#registering-a-model}

As a data scientist or AI engineer, you can register a model from the OpenShift AI dashboard and create the first version of the new model.

## Prerequisites

-   You are logged in to Red Hat OpenShift AI.
-   You have access to an available model registry in your deployment.

## Procedure

1.  From the OpenShift AI dashboard, click **AI hub** → **Models** → **Registry**.

2.  From the **Model registry** drop-down list, select the model registry that you want to register a model in.

3.  Click **Register model**.

    The **Register model** dialog opens.

4.  In the **Model details** section, configure details to apply to all versions of the model:

    1.  In the **Model name** field, enter a name for the model.

    2.  Optional: In the **Model description** field, enter a description for the model.

5.  In the **Version details** section, enter details to apply to the first version of the model:

    1.  In the **Version name** field, enter a name for the model version.

    2.  Optional: In the **Version description** field, enter a description for the first version of the model.

    3.  In the **Source model format** field, enter the name of the model format, for example, `ONNX`.

    4.  In the **Source model format version** field, enter the version of the model format.

6.  In the **Model location** section, specify the location of the model by providing either object storage details, or a URI.

    1.  To provide object storage details, ensure that the **Object storage** radio button is selected.

        <div>

        1.  To autofill the details of an existing connection:
            1.  Click **Autofill from connection**.
            2.  In the **Autofill from connection** dialog that opens, from the **Project** drop-down list, select the project that contains the connection.
            3.  From the **Connection name** drop-down list, select the connection that you want to use.

                This list contains only object storage types which contain a bucket.

            4.  Click **Autofill**.
        2.  Alternatively, manually fill out your object storage details:
            1.  In the **Endpoint** field, enter the endpoint of your S3-compatible object storage bucket.
            2.  In the **Bucket** field, enter the name of your S3-compatible object storage bucket.
            3.  In the **Region** field, enter the region of your S3-compatible object storage account.
            4.  In the **Path** field, enter a path to a model or folder. This path cannot point to a root folder.

        </div>
    2.  To provide a URI, ensure that the **URI** radio button is selected.

        <div>

        1.  In the **URI** field, enter the URI for the model.

            !!! important
                Deployment of models that are registered by using a URI is currently supported for public OCI repositories only.

        </div>

7.  Click **Register model**.


## Verification

-   The new model and version details are displayed on the **Details** tab for the model version.
-   The new model and version are displayed on the **Model registry** page.
