---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Configure Kueue for evaluation jobs {#evalhub-configure-kueue-for-evaluation-jobs}

To manage workload queuing and quotas for EvalHub evaluation jobs, configure Kueue in Red Hat build of Kueue. Install the Kueue Operator, create queue resources, and label tenant namespaces to complete this integration.

## Prerequisites

-   You have cluster administrator privileges.
-   You have a running EvalHub instance. For details, see [Deploy EvalHub with the TrustyAI Operator](evalhub-deploy-with-the-trustyai-operator.md).
-   You have already configured at least one EvalHub tenant namespace. See [Set up a tenant namespace](#evalhub-set-up-a-tenant-namespace).

## About this task

!!! important
    EvalHub Kueue integration is a Technology Preview feature only. Technology Preview features are not supported with Red Hat production service level agreements \(SLAs\) and might not be functionally complete. Red Hat does not recommend using them in production. These features provide early access to upcoming product features, enabling customers to test functionality and provide feedback during the development process.

## Procedure

1.  Install the Red Hat build of Kueue Operator from OperatorHub.

    Follow the instructions in [Red Hat build of Kueue on OpenShift](https://docs.redhat.com/en/documentation/openshift_container_platform/latest/html/ai_workloads/red-hat-build-of-kueue) to install the operator on your cluster.

2.  Optional: If your providers declare GPU requirements in runtime configuration, create resource flavors for different GPU types available in your cluster.

    Create a separate  resource flavor for each GPU model or node pool:

    ```yaml
    apiVersion: kueue.x-k8s.io/v1beta1
    kind: ResourceFlavor
    metadata:
      name: gpu-nvidia-l4
    spec:
      nodeLabels:
        nvidia.com/gpu.product: NVIDIA-L4
              
    ```

    ```yaml
    
    apiVersion: kueue.x-k8s.io/v1beta1
    kind: ResourceFlavor
    metadata:
      name: gpu-nvidia-h100
    spec:
      nodeLabels:
        nvidia.com/gpu.product: NVIDIA-H100-SXM5-80GB
              
    ```

    ```yaml
    
    apiVersion: kueue.x-k8s.io/v1beta1
    kind: ResourceFlavor
    metadata:
      name: default-flavor
    spec:
      nodeLabels: {}
    ```

    The `nodeLabels` field specifies labels that Kueue applies to pods at admission time. For GPU resource flavors, use labels that target specific GPU products.

    For CPU-only workloads, the `default-flavor` resource flavor has empty `nodeLabels`.

    For more details, see [../\_shared/openshift-container-platform/4/4-20/optimize/kueue-configuring-resourceflavors.md](../_shared/openshift-container-platform/4/4-20/optimize/kueue-configuring-resourceflavors.md)

3.  Create a cluster queue that defines the resource pool for evaluation workloads.

    Example of a cluster queue with separate resource flavors for different GPU types and a default flavor for CPU-only workloads:

    ```yaml
    apiVersion: kueue.x-k8s.io/v1beta1
    kind: ClusterQueue
    metadata:
      name: evaluation-workloads
    spec:
      namespaceSelector: {}
      resourceGroups:
      - coveredResources: ["cpu", "memory"]
        flavors:
        - name: default-flavor
          resources:
          - name: cpu
            nominalQuota: "20"
          - name: memory
            nominalQuota: "80Gi"
      - coveredResources: ["nvidia.com/gpu"]
        flavors:
        - name: gpu-nvidia-l4
          resources:
          - name: nvidia.com/gpu
            nominalQuota: "4"
        - name: gpu-nvidia-h100
          resources:
          - name: nvidia.com/gpu
            nominalQuota: "2"
    ```

    The configuration provides the following:

    -   20 CPU cores and 80 GiB memory for all workloads via the `default-flavor`
    -   4 NVIDIA L4 GPUs via the `gpu-nvidia-l4` resource flavor
    -   2 NVIDIA H100 GPUs via the `gpu-nvidia-h100` resource flavor
4.  Create a local queue in each EvalHub tenant namespace, pointing to the cluster queue.

    ```yaml
    apiVersion: kueue.x-k8s.io/v1beta1
    kind: LocalQueue
    metadata:
      name: evaluation-queue
      namespace: <namespace>
    spec:
      clusterQueue: evaluation-workloads
    ```

5.  Label the EvalHub tenant namespace for Kueue management:

    ```
    $ oc label namespace <namespace> kueue.openshift.io/managed=true
    ```

    This label is in addition to the EvalHub tenant label \(`evalhub.trustyai.opendatahub.io/tenant=`\) that was applied when you created the tenant namespace. Both labels are required for Kueue integration.


## Verification

1.  Confirm that both labels are set on the namespace:

    ```
    $ oc get namespace <namespace> --show-labels | grep -E "kueue.openshift.io|evalhub"
    ```

    The output must include both `kueue.openshift.io/managed=true` and `evalhub.trustyai.opendatahub.io/tenant=`.

2.  Confirm that the resource flavors are created and active:

    ```
    $ oc get resourceflavor
    ```

    The command lists resource flavors with their configured `nodeLabels`.

3.  Confirm that the cluster queue is created and active:

    ```
    $ oc get clusterqueue evaluation-workloads -o yaml
    ```

    Check the `status.conditions` to ensure the cluster queue is active and admits workloads.

4.  Confirm that the local queue is created and active:

    ```
    $ oc get localqueue -n <namespace>
    ```

    The local queue must have status `Active`.

5.  Submit a test evaluation job and verify that it transitions through the expected states.

    When you submit a job with a Kueue queue specified, the job must enter the `pending` state while waiting for Kueue to admit the workload. Once resources are available in the queue, the job transitions to `running`.

    For details, see [Submit an evaluation job](#evalhub-submit-an-evaluation-job).


## Additional resources

-   [Red Hat build of Kueue on OpenShift](https://docs.redhat.com/en/documentation/openshift_container_platform/latest/html/ai_workloads/red-hat-build-of-kueue)
-   [Configure GPU resources for an evaluation provider](evalhub-configure-provider-gpu-resources.md)
