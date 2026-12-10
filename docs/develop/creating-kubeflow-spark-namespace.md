---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Use the Spark Operator in a custom namespace {#creating-kubeflow-spark-namespace}

You can utilize the Kubeflow Spark Operator in a custom namespace. The following documentation explains how to view the `Role`, `RoleBinding`, and `ServiceAccount` resources in the default `redhat-ods-applications` and add them to a custom namespace.

## Prerequisites

-   You have installed OpenShift 4.19 or newer.
-   You have cluster administrator privileges.
-   You have installed the Kubeflow Spark Operator on your OpenShift AI instance.
-   You have installed the OpenShift CLI \(`oc`\).

## Procedure

1.  To get the `ServiceAccount` resource YAML, run the following command:

    ```terminal
    $ oc get serviceaccount spark-operator-spark -n redhat-ods-applications -o yaml
    ```

    Then, update the `namespace:` field to your custom namespace.

2.  To get the `Role` resource YAML, run the following command:

    ```terminal
    $ oc get role spark-operator-role -n redhat-ods-applications -o yaml
    ```

    Then, update the `namespace:` field to your custom namespace.

3.  To get the `RoleBinding` resource YAML, run the following command:

    ```terminal
    $ oc get rolebinding spark-operator-rolebinding -n redhat-ods-applications -o yaml
    ```

    Then, update the two `namespace:` fields to your custom namespace.

4.  If you are creating a `SparkConnect` resource in the custom namespace, also get the `NetworkPolicy` resource YAML by running the following command:

    ```terminal
    $ oc get networkpolicy spark-operator-allow-internal -n redhat-ods-applications -o yaml
    ```

    Then, update the `namespace:` field to your custom namespace.

5.  Save the new resources to a file or multiple files.

6.  Apply the changes to your custom namespace with the following command:

    ```terminal
    $ oc apply -f <resources-file(s).yaml> -n <custom-namespace>
    ```
