---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Enable high availability and autoscaling for OGX {#ogx-high-avail-and-auto}

You can configure OGX servers to remain available if a pod restarts, an application crashes, or node maintenance occurs. You can also enable autoscaling to adjust server capacity automatically based on resource usage. This procedure shows how to configure high availability and autoscaling for OGX server pods by using the `OGXServer` custom resource.

## Prerequisites

-   You have installed OpenShift 4.19 or later.
-   You have logged in to Red Hat OpenShift AI.
-   You have cluster administrator privileges for your OpenShift cluster.
-   You have activated the OGX Operator in OpenShift AI. For more information, see [Activating the OGX Operator](activating-the-ogx-operator.md).
-   You have installed the OpenShift CLI \(`oc`\) as described in the documentation for your cluster:
    -   [Installing the OpenShift CLI](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/cli_tools/openshift-cli-oc#installing-openshift-cli) for OpenShift Container Platform
    -   [Installing the OpenShift CLI](https://docs.redhat.com/en/documentation/red_hat_openshift_service_on_aws/4/html/cli_tools/openshift-cli-oc#installing-openshift-cli) for Red Hat OpenShift Service on AWS

## Procedure

1.  To enable high availability for your OGX server, add the following parameters to your `OGXServer` CR:

    ```yaml
    spec:
      replicas: 2 # Runs two OGX pods for high availability
      server:
        podDisruptionBudget:
          maxUnavailable: 1 # Keeps at least one server pod available during voluntary disruptions
        topologySpreadConstraints: # Specifies how matching pods are spread across the cluster topology
          - maxSkew: 1 # Minimizes replica imbalance across zones
            topologyKey: topology.kubernetes.io/zone # Uses the node zone label as the failure domain
            whenUnsatisfiable: ScheduleAnyway # Allows scheduling even if constraints cannot be fully satisfied
            labelSelector:
              matchLabels:
                app.kubernetes.io/instance: ogxserver-sample # Considers only pods from the same application instance
    ```

2.  To enable autoscaling for your OGX server, add the following parameters to your `OGXServer` CR:

    ```yaml
    spec:
      server:
        autoscaling: # Configures a HorizontalPodAutoscaler (HPA) for the server pods
          minReplicas: 1 # Minimum number of replicas maintained by the HPA
          maxReplicas: 5 # Maximum number of replicas maintained by the HPA
          targetCPUUtilizationPercentage: 75 # Enables CPU-based scaling
          targetMemoryUtilizationPercentage: 70 # Enables memory-based scaling
    ```


## Additional resources

-   [Controlling pod placement by using pod topology spread constraints](https://docs.redhat.com/en/documentation/openshift_container_platform/latest/html/nodes/controlling-pod-placement-onto-nodes-scheduling#nodes-scheduler-pod-topology-spread-constraints)
-   [Automatically scaling pods with horizontal pod autoscaling](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/nodes/working-with-pods#nodes-pods-autoscaling)
