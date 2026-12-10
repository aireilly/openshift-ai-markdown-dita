---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Add feature definitions and initialize your Feature Store instance {#adding-feature-definitions-and-initializing-your-feature-store-instance}

Initialize the Feature Store instance to start using it.

## Prerequisites

-   An ML engineer on your team has given you a Python file that defines features. For more information about how to define features, see *Defining features*.
-   If you want to store the feature registry in cloud storage or in a database, you have configured storage for the feature registry. For example, if the provider is GCP, you have created a Cloud Storage bucket for the feature registry.
-   You have the `cluster-admin` role in OpenShift.
-   You have created a Feature Store instance in your project.

## About this task

When you initialize the Feature Store instance, Feature Store completes the following tasks:

-   Scans the Python files in your feature repository and finds all Feature Store object definitions, such as feature views, entities, and data sources.

    **Note:** Feature Store reads all Python files recursively, including subdirectories, even if they do not contain feature definitions. For information on identifying Python files, such as imperative scripts that you want Feature Store to ignore, see *Specifying files to ignore*.

-   Validates your feature definitions, for example, by checking for uniqueness of features within a feature view.
-   Syncs the metadata about objects to the feature registry. If a registry does not exist, Feature Store creates one. The default registry is a simple Protobuf binary file on disk \(locally or in an object store\).
-   Creates or updates all necessary Feature Store infrastructure. The exact infrastructure that Feature Store creates depends on the provider configuration that you have set in `feature_store.yaml`. For example, when you specify `local` as your provider, Feature Store creates the infrastructure on the local cluster.

    **Note:** When you use a cloud provider, such as Google Cloud Platform or Amazon Web Service, the `feast apply` command creates cloud infrastructure that might incur costs for your organization.


## Procedure

1.  In the OpenShift console, select **Workloads** → **Pods**.

2.  Make sure that your project is the current project.

3.  Click the `feast` pod and then select **Pod details**.

4.  Scroll down to see the online container. This container is the deployment for the online server, and it makes the feature server REST API available in the OpenShift cluster.

5.  Scroll up and then click **Terminal**.

6.  Copy the feature definition \(`.py`\) file to your Feature Store directory.

7.  To create a feature registry and add the feature definitions to the registry, run the following command:

    ```
    feast apply
    ```


## Verification

-   You should see output similar to the following that indicates that the features in the feature definition file were successfully added to the registry:

    ```
    Created project credit_scoring_local
    Created entity zipcode
    Created entity dob_ssn
    Created feature view zipcode_features
    Created feature view credit_history
    Created on demand feature view total_debt_calc
    
    Created sqlite table credit_scoring_local_credit_history
    Created sqlite table credit_scoring_local_zipcode_features
    ```

-   In the OpenShift console, select **Workloads** → **Deployments** to view the deployment pod.
