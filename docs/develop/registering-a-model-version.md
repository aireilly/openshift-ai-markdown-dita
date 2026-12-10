---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Register a model version {#registering-a-model-version}

You can register a new model version.

## Prerequisites

-   You have logged in to Red Hat OpenShift AI.
-   You have access to an available model registry in your deployment.

## Procedure

1.  From the OpenShift AI dashboard, click **AI hub** → **Models** → **Registry**.

2.  From the **Model registry** drop-down list, select the model registry that you want to register a model version in.

3.  In the **Model name** column, click the name of the model that you want to register a new version of.

    The details page for the model opens.

4.  Click the **Versions** tab, and then click **Register new version**.

5.  In the **Version details** section, enter details to apply to this version of the model:

    1.  In the **Version name** field, enter a name for the model version.

    2.  Optional: In the **Version description** field, enter a description for this version of the model.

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

7.  Click **Register new version**.


## Verification

-   The new model version is displayed in the **Latest versions** section on the **Overview** tab on the model details page.
-   The new model version is displayed in the **Latest version** column on the **Model registry** page.
