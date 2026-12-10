---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Feature Store workflow {#feature-store-workflow}

The Feature Store workflow involves the following tasks OpenShift cluster administrators, and machine learning \(ML\) engineers or data scientists:

**Cluster administrator**

Installs and configures Feature Store, as described in *Chapter 2. Configuring Feature Store*:

1.  Installs OpenShift AI.
2.  Enables the Feature Store component by using the Feature Store operator.
3.  Creates a project.
4.  In the project, creates a Feature Store instance by using a `feast.yaml` file that specifies the offline and online stores.
5.  Sets up Feature Store so that ML Engineers and data scientists can push and retrieve features to use for model training and inference.

**ML Engineer or data scientist**

-   Prepares features, as described in *Chapter 3: Defining features*:
    1.  Creates a feature definition file.
    2.  Defines the data sources and other Feature Store objects.
    3.  Makes features available for real-time inference.
-   Prepares features for model training and real-time inference, as described in *Chapter 4. Retrieving features for model training*:
    1.  Makes features available to models.
    2.  Uses `feast` Python APIs to retrieve features for model training and inference.
