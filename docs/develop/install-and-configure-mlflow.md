---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Install and configure MLflow {#install-and-configure-mlflow}

Deploy MLflow on your cluster by using the Red Hat OpenShift AI Operator, then configure the `MLflow` custom resources and the role-based access control that govern experiment tracking.

To set up MLflow, a cluster administrator completes the following work:

-   Deploys the MLflow instance and its storage by enabling the Operator component and creating an `MLflow` custom resource.
-   Tunes the deployment by using the parameters of the `MLflow` and `MLflowConfig` custom resources.
-   Reviews the aggregate cluster roles and the RBAC model that control access to the MLflow API.
