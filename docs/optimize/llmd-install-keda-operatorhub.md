---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Installing the Custom Metrics Autoscaler Operator {#llmd-install-keda-operatorhub}

Install the Custom Metrics Autoscaler Operator and create a `KedaController` resource to enable KEDA autoscaling for LLM inference workloads.

## Prerequisites

-   You have cluster administrator privileges.
-   No other KEDA installation is present on the cluster.

## Procedure

1.  Log in to the OpenShift web console as a cluster administrator.

2.  Navigate to **Operators → OperatorHub**.

3.  Search for **Custom Metrics Autoscaler**.

4.  Select **Custom Metrics Autoscaler** provided by Red Hat, and click **Install**.

5.  On the **Install Operator** page, configure the following settings:

    1.  **Update channel**: `stable`

    2.  **Installation mode**: **A specific namespace on the cluster**

    3.  **Installed Namespace**: `openshift-keda`. The namespace is created if it does not exist.

    4.  **Update approval**: **Automatic** or **Manual**

6.  Click **Install**, and wait until the Operator status is **Succeeded**.

7.  Create the `KedaController` resource, which installs the KEDA components:

    1.  Navigate to **Operators → Installed Operators → Custom Metrics Autoscaler**.

    2.  On the **KedaController** tab, click **Create KedaController**.

    3.  Keep the name `keda` and the namespace `openshift-keda`, and click **Create**.


    Alternatively, apply the following resource by using the CLI:

    ```yaml
    apiVersion: keda.sh/v1alpha1
    kind: KedaController
    metadata:
      name: keda
      namespace: openshift-keda
    spec:
      watchNamespace: ""   # an empty value watches all namespaces
    ```

    KEDA watches `ScaledObject` resources only in the namespaces specified by `watchNamespace`. Leave the value empty so that KEDA can autoscale `LLMInferenceService` workloads in all namespaces.


## Verification

1.  Verify that the KEDA pods are running:

    ```
    $ oc get pods -n openshift-keda
    ```

    Example output:

    ```
    NAME                                                  READY   STATUS    RESTARTS   AGE
    custom-metrics-autoscaler-operator-5d7f8c8d8b-x9k2m   1/1     Running   0          5m
    keda-admission-6f9c7d8b6d-2kqzv                       1/1     Running   0          90s
    keda-metrics-apiserver-7d5c6f8f7b-p4j9n               1/1     Running   0          90s
    keda-operator-6c8b5d7f5b-t8w4p                        1/1     Running   0          90s
    ```

    If only the `custom-metrics-autoscaler-operator` pod is running, the `KedaController` resource has not been created.

2.  Verify that the CRDs are installed:

    ```
    $ oc get crd scaledobjects.keda.sh triggerauthentications.keda.sh
    ```


## Next steps

To use Prometheus triggers that query OpenShift monitoring, review *TriggerAuthentication for OpenShift Prometheus queries*. The odh-model-controller creates the required authentication resources automatically.
