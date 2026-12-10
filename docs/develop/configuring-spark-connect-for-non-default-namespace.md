---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Configure Spark Connect for a non-default namespace {#configuring-spark-connect-for-non-default-namespace}

You can deploy a Spark Connect server in a namespace other than `redhat-ods-applications` to isolate workloads by team or project. Because the Spark Operator creates RBAC and NetworkPolicy resources only in `redhat-ods-applications` during initial deployment, you must manually create these resources in the target namespace before deploying the `SparkConnect` custom resource.

## Prerequisites

-   A Spark Connect server is deployed successfully in `redhat-ods-applications`, confirming that the Spark Operator is working correctly.
-   You have cluster administrator privileges for the OpenShift cluster.
-   The OpenShift CLI \(`oc`\) is installed.
-   You know the target namespace where you want to deploy the Spark Connect server.

## About this task

!!! important
    Spark Connect on OpenShift AI is a Technology Preview feature only. Technology Preview features are not supported with Red Hat production service level agreements \(SLAs\) and might not be functionally complete. Red Hat does not recommend using them in production. These features provide early access to upcoming product features, enabling customers to test functionality and provide feedback during the development process.

    For more information about the support scope of Red Hat Technology Preview features, see [Technology Preview Features Support Scope](https://access.redhat.com/support/offerings/techpreview/).

## Procedure

1.  Create the `ServiceAccount` in the target namespace.

    In the following command, replace `<target_namespace>` with the name of your namespace:

    ```terminal
    $ cat <<EOF | oc apply -f -
    apiVersion: v1
    kind: ServiceAccount
    metadata:
      name: spark-operator-spark
      namespace: <target_namespace>
    EOF
    ```

2.  Create the `Role` with the required permissions in the target namespace.

    The Spark driver needs permissions to create and manage executor pods, `ConfigMaps`, `PersistentVolumeClaims`, and `Services`:

    ```terminal
    $ cat <<EOF | oc apply -f -
    apiVersion: rbac.authorization.k8s.io/v1
    kind: Role
    metadata:
      name: spark-role
      namespace: <target_namespace>
    rules:
    - apiGroups:
      - ""
      resources:
      - pods
      - configmaps
      - persistentvolumeclaims
      - services
      verbs:
      - get
      - list
      - watch
      - create
      - update
      - patch
      - delete
      - deletecollection
    EOF
    ```

3.  Create the `RoleBinding` to connect the `ServiceAccount` to the `Role`:

    ```terminal
    $ cat <<EOF | oc apply -f -
    apiVersion: rbac.authorization.k8s.io/v1
    kind: RoleBinding
    metadata:
      name: spark-role-binding
      namespace: <target_namespace>
    subjects:
    - kind: ServiceAccount
      name: spark-operator-spark
    roleRef:
      kind: Role
      name: spark-role
      apiGroup: rbac.authorization.k8s.io
    EOF
    ```

4.  Create the `NetworkPolicy` to allow Spark internal communication and workbench connectivity:

    ```terminal
    $ cat <<EOF | oc apply -f -
    apiVersion: networking.k8s.io/v1
    kind: NetworkPolicy
    metadata:
      name: spark-operator-allow-internal
      namespace: <target_namespace>
    spec:
      podSelector:
        matchLabels:
          sparkoperator.k8s.io/launched-by-spark-operator: "true"
      policyTypes:
        - Ingress
      ingress:
        - ports:
            - port: 7078
              protocol: TCP
            - port: 7079
              protocol: TCP
            - port: 4040
              protocol: TCP
          from:
            - podSelector: {}
            - namespaceSelector:
                matchLabels:
                  network.openshift.io/policy-group: ingress
        - ports:
            - port: 15002
              protocol: TCP
          from:
            - podSelector: {}
            - namespaceSelector:
                matchLabels:
                  opendatahub.io/dashboard: "true"
              podSelector:
                matchLabels:
                  opendatahub.io/workbenches: "true"
    EOF
    ```

    -   Ports 7078 and 7079 enable remote procedure call \(RPC\) and block manager communication between the Spark driver and executor pods.
    -   Port 4040 enables the Spark UI.
    -   Port 15002 enables gRPC connectivity from workbench pods in namespaces managed by the OpenShift AI dashboard.
5.  Deploy the `SparkConnect` custom resource in the target namespace.

    Create a YAML file with the `metadata.namespace` field set to your target namespace and apply it:

    ```terminal
    $ oc apply -f spark-connect-server.yaml
    ```

    For the complete `SparkConnect` custom resource example, see [SparkConnect custom resource and infrastructure reference](sparkconnect-cr-and-infrastructure-reference.md).


## Verification

1.  Verify that the server pod is running in the target namespace:

    ```terminal
    $ oc get pods -n <target_namespace> -l sparkoperator.k8s.io/launched-by-spark-operator=true
    ```

    The output shows a pod with a `Running` status.

2.  Verify that the auto-created `Service` exists:

    ```terminal
    $ oc get svc -n <target_namespace> -l sparkoperator.k8s.io/connect-name=spark-connect
    ```

    The output shows a ClusterIP `Service` exposing port 15002.

3.  Verify that the RBAC resources are created correctly:

    ```terminal
    $ oc get serviceaccount spark-operator-spark -n <target_namespace>
    $ oc get role spark-role -n <target_namespace>
    $ oc get rolebinding spark-role-binding -n <target_namespace>
    ```

4.  Verify that the `NetworkPolicy` was created in the target namespace:

    ```terminal
    $ oc get networkpolicy spark-operator-allow-internal -n <target_namespace>
    ```
