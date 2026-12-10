---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Prepare the model for deployment {#t-fdt-preparing-the-model-for-deployment}

After you train a model, you can deploy it by using the OpenShift AI model serving capabilities. Model serving in OpenShift AI requires that you store models in object storage so that the model server pods can access them.

## Prerequisites

-   You created the `My Storage` connection and have added it to your workbench.

    ![Data storage in workbench](../images/t-fdt-ds-project-connections.png)


## About this task

To prepare a model for deployment, you must move the model from your workbench to your S3-compatible object storage. Use the connection that you created in the [Configure storage credentials](t-fdt-storing-data-with-connections.md) section and upload the model from a notebook.

## Procedure

1.  In your JupyterLab environment, open the `2_save_model.ipynb` file.

2.  Follow the instructions in the notebook to make the model accessible in storage.


## Verification

When you have completed the notebook instructions, the `models/fraud/1/model.onnx` file is in your object storage and it is ready for your model server to use.

## Next steps

[Deploy the model](t-fdt-deploying-the-model.md)
