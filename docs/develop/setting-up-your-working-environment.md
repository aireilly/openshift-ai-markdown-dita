---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Set up your working environment {#setting-up-your-working-environment}

You must set up your Red Hat OpenShift AI working environment so that you can use features in your machine learning workflow.

## Prerequisites

-   You have access to the OpenShift AI project in which your cluster administrator has set up the Feature Store instance.

## Procedure

1.  From the OpenShift AI dashboard, click **Projects**.

2.  Click the name of the project in which your cluster administrator has set up the Feature Store instance.

3.  In the project in which the cluster administrator set up Feature Store, create a workbench, as described in [Creating a workbench](creating-a-project-workbench.dita).

4.  To open the IDE \(for example, JuypterLab\), in a new window, click the open icon \(![The open icon](../images/open.png)\) next to the workbench.

5.  Add a `feature_store.yaml` file to your notebook environment. For example, upload a local file or clone a Git repo that contains the file, as described in [Uploading an existing notebook file to JupyterLab from a Git repository by using the CLI](uploading-an-existing-notebook-file-to-jupyterlab-from-a-git-repository-using-cli.md).

6.  Open a new Python notebook.

7.  In a cell, run the following command to install the `feast` CLI:

    ```
    ! pip install feast
    ```


## Verification

1.  Run the following command to list the available features:

    ```
    ! feast features list
    ```

    The output should show a list of features, Feature View and data type similar to the following:

    ```
    Feature	Feature         View          Data Type
    credit_card_due	        credit_history			Int64
    mortgage_due	        credit_history			Int64
    student_loan_due	    credit_history			Int64
    vehicle_loan_due	    credit_history			Int64
    city			        zipcode_features		String
    state			        zipcode_features		String
    location_type		    zipcode_features		String
    ```

2.  Optionally, run the following commands to list the registered feast projects, feature views, and entities.

    ```
    ! feast projects list
    
    ! feast feature-views list
    
    ! feast entities list
    ```
