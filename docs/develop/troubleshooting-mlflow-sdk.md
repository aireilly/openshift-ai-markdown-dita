---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# MLflow SDK troubleshooting {#troubleshooting-mlflow-sdk}

If you encounter errors when working with experiments or artifacts in the MLflow SDK, use the following information to resolve common issues and error messages.

If your issue is not described here, contact Red Hat support.

**Common issues**

403 or permission denied
:    

    Problem
    :   The active project is missing the required role-based access control \(RBAC\) permissions.

    Resolution
    :   Verify that your user or service account has the necessary role binding in the active project.

Workspace not found
:    

    Problem
    :   The SDK cannot locate the workspace because the project name is incorrect, the namespace is filtered, or no workspace was selected.

    Resolution
    :   Verify that your project name is correct and that the namespace is not restricted. Ensure that you have selected a workspace in your MLflow environment settings by using one of the following methods:

        -   The `MLFLOW_TRACKING_AUTH=kubernetes-namespaced` environment variable.
        -   The `MLFLOW_WORKSPACE=<workspace_name>` environment variable.
        -   The `mlflow.set_workspace("team-a")` Python function.

Artifact override is not applied
:    

    Problem
    :   The `MLflowConfig` resource is missing, has the wrong name, or exists in the wrong project. Alternatively, the associated secret does not exist.

    Resolution
    :   Ensure that an `MLflowConfig` resource exists and is named `mlflow`. Verify that the `mlflow-artifact-connection` secret is present in the namespace.

Kubernetes-namespaced authentication plugin cannot resolve credentials
:    

    Problem
    :   The authentication plugin is missing a service account token \(when running in-cluster\) or an active `kubeconfig` context \(when running locally\).

    Resolution
    :   If running in-cluster, ensure the service account has a valid token. If running locally, verify that your `kubeconfig` context is active and points to the correct cluster and project by running `oc project`.

Artifact writes go to the default storage location
:    

    Problem
    :   The `MLflowConfig` resource does not exist in the active project, or the `artifactRootSecret` is invalid.

    Resolution
    :   Create the `MLflowConfig` resource in your active project and verify that the `artifactRootSecret` contains the correct connection credentials.

JSON decode error: Expecting value
:    

    Problem
    :   The Red Hat OpenShift AI authentication token is missing or invalid. Consequently, OpenShift AI receives an HTML response from MLflow instead of the expected JSON, causing OpenShift AI to prompt for a login.

    Resolution
    :   Log in to the OpenShift cluster by running the `oc login` command. Ensure that your environment uses the `MLFLOW_TRACKING_AUTH=kubernetes-namespaced` environment variable to authenticate requests.
