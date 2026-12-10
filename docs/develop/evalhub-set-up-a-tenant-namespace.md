---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Set up a tenant namespace {#evalhub-set-up-a-tenant-namespace}

Register a namespace as an EvalHub tenant so that users, programmatic clients, and agents can submit evaluation jobs in that namespace.

## Prerequisites

-   You have cluster administrator privileges.
-   You have a running EvalHub instance.
-   You have a namespace to use as a tenant.

## Procedure

1.  Add the tenant label to the namespace:

    ```terminal
    $ oc label namespace <namespace> evalhub.trustyai.opendatahub.io/tenant=
    ```

    The label value is intentionally empty. The TrustyAI Operator checks for the presence of the label, not its value.

    !!! note
        Use a dedicated namespace for EvalHub rather than `redhat-ods-applications`, as described in [evalhub-deploy-with-the-trustyai-operator.md\#](evalhub-deploy-with-the-trustyai-operator.md). The `redhat-ods-applications` namespace has `NetworkPolicy` resources that restrict cross-namespace traffic, which requires additional labeling on tenant namespaces. If EvalHub is deployed in `redhat-ods-applications`, label each tenant namespace to allow the evaluation `Job` sidecar to communicate with the EvalHub server:

        ```terminal
        $ oc label namespace <namespace> opendatahub.io/generated-namespace=true
        ```

        Review the `NetworkPolicy` resources with `oc get networkpolicy -n <evalhub-server-namespace>` to determine any additional requirements.

    The TrustyAI Operator watches for this label and automatically provisions the following resources in the labeled namespace:

    -   A job `ServiceAccount` used by evaluation `Job` pods as their identity.
    -   A `Role` and `RoleBinding` granting the job `ServiceAccount` permission to create `status-events` for reporting job progress.
    -   A `RoleBinding` granting the EvalHub API `ServiceAccount` permission to create and delete `Job` resources in the tenant namespace.
    -   A `RoleBinding` granting the EvalHub API `ServiceAccount` permission to manage `ConfigMap` resources used to mount job specifications into `Job` pods.
    -   A `RoleBinding` granting the job `ServiceAccount` access to MLflow resources when MLflow is configured.
    -   A service CA `ConfigMap` with the cluster CA bundle injected by OpenShift, so that `Job` pods can make HTTPS requests to the EvalHub API.

        When the tenant label is removed from a namespace, the controller cleans up all provisioned resources automatically.


## Verification

1.  Confirm that the tenant label is set on the namespace:

    ```terminal
    $ oc get namespace <namespace> --show-labels | grep evalhub
    ```

2.  Confirm that the operator provisioned the expected resources in the tenant namespace:

    ```terminal
    $ oc get serviceaccount,rolebinding,configmap -n <namespace> | grep evalhub
    ```

    The output should include a `ServiceAccount`, `RoleBinding` resources, and a service CA `ConfigMap` created by the operator.
