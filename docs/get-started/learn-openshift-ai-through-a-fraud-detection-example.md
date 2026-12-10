---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Learn OpenShift AI through a fraud detection example {#GUID-c9e7335b-16e5-48e8-9759-1b330dc567d4}

Welcome! In this tutorial, you learn how to use data science, artificial intelligence \(AI\), and machine learning \(ML\) in an OpenShift development workflow. You complete the tasks for this tutorial in Red Hat OpenShift AI without installing any software on your computer.

-   Explore a pre-trained fraud detection model by using a Jupyter notebook.
-   Deploy the model by using OpenShift AI model serving.
-   Refine and train the model by using automated pipelines.
-   Learn how to train the model by using distributed computing frameworks.
-   Implement machine learning features to ensure consistency between training and inference.

## Understand the fraud detection model {#_understand_the_fraud_detection_model .section}

The example fraud detection model monitors credit card transactions for potential fraudulent activity. It analyzes the following credit card transaction details:

-   The geographical distance from an earlier credit card transaction.
-   The price of the current transaction, compared to the median price of all the transactions.
-   Whether the user completed the transaction by using the hardware chip in the credit card, by entering a PIN number, or by making an online purchase.

Based on this data, the model outputs the likelihood of the transaction being fraudulent.

## Prerequisites {#_prerequisites .section}

You must have access to an OpenShift cluster which has Red Hat OpenShift AI installed.

!!! important
    If your cluster uses self-signed certificates, before you begin the tutorial, your OpenShift AI administrator must add self-signed certificates for OpenShift AI as described in the *Working with certificates* documentation.

If you’re ready, start the tutorial by navigating to the OpenShift AI dashboard.

## Additional resources

-   [Secure OpenShift AI connections and communications with certificates](../secure/header-rhoai-3-secure-connections.md)
