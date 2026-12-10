---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Set up a local feature store {#t-fdt-setting-up-a-local-feature-store}

In the Implementing features with Feature Store notebook, `8_feature_store_feast.ipynb`, you use Feature Store in local mode, with a SQLite-based registry and online store and a file-based offline store, which requires no external infrastructure.

## Prerequisites

-   You have imported the \{deliverable\} files into your JupyterLab environment as described in [Import tutorial files](#t-fdt-importing-files-into-jupyter).
-   You have run the `1_experiment_train.ipynb` notebook and it produces the `artifact/scaler.pkl`.

## About this task

The Fraud Detection tutorial is not intended for a production environment. The `8_feature_store_feast.ipynb` notebook uses local mode as a fully functional alternative.

For information on using Feature Store in a production environment, see [Manage machine learning features](../develop/feature-store.md)

## Procedure

1.  In your JupyterLab environment, open the `8_feature_store_feast.ipynb` file and follow the instructions in the notebook.

    The notebook guides you through the following tasks:

    1.  Install the `feast` Python package.

    2.  Prepare a 10,000-row data subset with entity IDs and timestamps \(required by Feature Store\).

    3.  Configure a local Feature Store instance.

    4.  Define feature views and a feature service.

    5.  Apply the definitions to the Feature Store registry.

    6.  Materialize features to the online store.

    7.  Retrieve historical features \(training use case\) and verify data integrity.

    8.  Retrieve online features \(inference use case\).

    9.  Integrate Feature Store features with the fraud detection model.
