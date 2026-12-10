---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Deploy a Spark Connect server on OpenShift AI {#deploying-spark-connect-server-on-rhoai}

You can deploy a Spark Connect server on OpenShift AI by creating a `SparkConnect` custom resource in a namespace that an administrator has configured with the required RBAC resources. After you deploy the server, the Kubeflow Spark Operator automatically creates a ClusterIP Service that provides a stable DNS endpoint for workbench connectivity.

## Prerequisites

-   Red Hat OpenShift AI 3.5 or later is installed.
-   The `DataScienceCluster` resource is configured with the `sparkoperator` component set to `Managed`.
-   The `DataScienceCluster` resource is configured with the `workbenches` component set to `Managed`.
-   An administrator has configured a namespace with the required ServiceAccount, Role, RoleBinding, and NetworkPolicy resources for Spark Connect.
-   You have access to the configured namespace.
-   The OpenShift CLI \(`oc`\) is installed.

## Procedure

1.  Create a YAML file for the `SparkConnect` resource. The following example shows a basic `SparkConnect` configuration:

    ```yaml
    apiVersion: sparkoperator.k8s.io/v1alpha1
    kind: SparkConnect
    metadata:
      name: spark-connect
      namespace: <your_namespace>
    spec:
      sparkVersion: 4.0.1
      server:
        template:
          spec:
            containers:
            - name: spark-kubernetes-driver
              image: quay.io/opendatahub/data-processing:Spark-v4.0.1
              imagePullPolicy: Always
              resources:
                requests:
                  cpu: 1
                  memory: 1Gi
                limits:
                  cpu: 1
                  memory: 1Gi
            serviceAccountName: spark-operator-spark
            securityContext: {}
      executor:
        instances: 2
        cores: 1
        memory: 512m
        template:
          spec:
            containers:
            - name: spark-kubernetes-executor
              image: quay.io/opendatahub/data-processing:Spark-v4.0.1
              imagePullPolicy: Always
            securityContext: {}
    ```

    !!! note
        The `securityContext: {}` field at the pod level is intentionally empty. On OpenShift, the restricted-v2 Security Context Constraint \(SCC\) automatically enforces security restrictions such as `runAsNonRoot`, capability dropping, and seccomp profiles. Do not add explicit security context fields to the `SparkConnect` custom resource.

2.  Apply the `SparkConnect` custom resource:

    ```terminal
    $ oc apply -f spark-connect-server.yaml
    ```

3.  Verify that the Spark Connect server pod is running:

    ```terminal
    $ oc get pods -n <your_namespace> -l sparkoperator.k8s.io/launched-by-spark-operator=true
    ```

    The output shows a pod named `spark-connect-server` with a `Running` status:

    ```terminal
    NAME                     READY   STATUS    RESTARTS   AGE
    spark-connect-server     1/1     Running   0          30s
    ```

4.  Verify that the Operator has created the ClusterIP `Service` automatically:

    ```terminal
    $ oc get svc -n <your_namespace> -l sparkoperator.k8s.io/connect-name=spark-connect
    ```

    The output shows the auto-created `Service` exposing ports for Spark internal communication and gRPC connectivity:

    ```terminal
    NAME                     TYPE        CLUSTER-IP      EXTERNAL-IP   PORT(S)                                   AGE
    spark-connect-server     ClusterIP   172.30.x.x      <none>        7078/TCP,7079/TCP,4040/TCP,15002/TCP      30s
    ```

    !!! note
        The Operator creates this `Service` automatically. You do not need to create a `Service` manually. The `Service` DNS name follows the convention `<connect_name>-server.<namespace>.svc.cluster.local`. For example, the DNS name is `spark-connect-server.<your_namespace>.svc.cluster.local`.

5.  Record the `Service` DNS name for use in the workbench connection string:

    ```terminal
    spark-connect-server.<namespace>.svc.cluster.local
    ```

    Workbench users use this DNS name with port 15002 to construct the `sc://` connection URL in their workbench notebooks.
