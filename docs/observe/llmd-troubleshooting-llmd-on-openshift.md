---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Troubleshoot Distributed Inference with llm-d on OpenShift Container Platform {#troubleshooting-llmd-on-openshift}

Use the following information to diagnose and resolve common issues when deploying and operating Distributed Inference with llm-d on OpenShift Container Platform.

!!! important
    If you cannot resolve an issue, collect debug information and contact Red Hat Support. For more information, see [Collect diagnostic data on OpenShift](running-must-gather-on-openshift.md).

`LLMInferenceService` pod stuck in Pending due to insufficient resources
:   The KServe inference pod is created but not scheduled. The pod events show `FailedScheduling` with messages about insufficient CPU, memory, or GPU resources.

Default resource requests for inference pods are 2 CPU and 16 Gi memory. On small clusters, these requests might exceed available worker node capacity.

To resolve this issue:

1.  Check available node resources:

    ```terminal
    $ oc describe nodes | grep -A 10 "Allocated resources"
    ```

2.  Reduce resource requests in the `LLMInferenceService` spec to fit available nodes:

    ```yaml
    template:
      containers:
      - name: main
        resources:
          limits:
            cpu: "2"
            memory: 16Gi
            nvidia.com/gpu: "1"
          requests:
            cpu: "500m"
            memory: 2Gi
            nvidia.com/gpu: "1"
    ```

3.  Verify GPU availability:

    ```terminal
    $ oc get nodes -l nvidia.com/gpu.present=true
    $ oc describe nodes | grep -A 5 "nvidia.com/gpu"
    ```


Gateway pod stuck in Pending due to insufficient CPU
:   The Service Mesh gateway deployment has default resource requests that might be too large for small clusters. The gateway deployment requests 4 CPU, but worker nodes might have less allocatable CPU.

To resolve this issue, patch the gateway deployment to reduce CPU requests:

```terminal
$ oc patch deployment <gateway_deployment_name> \
  -n redhat-ods-applications --type=json \
  -p '[{"op":"replace","path":"/spec/template/spec/containers/0/resources","value":{"requests":{"cpu":"500m","memory":"1Gi"},"limits":{"cpu":"2","memory":"4Gi"}}}]'
```

where:

`<gateway_deployment_name>`
:   Specifies the name of the gateway deployment. Check the deployment name with `oc get deployments -n redhat-ods-applications | grep gateway`.

`ImageDigestMirrorSet` not taking effect
:   After applying the `ImageDigestMirrorSet`, images still fail to pull from `registry.redhat.io/rhoai`.

The `ImageDigestMirrorSet` requires a machine config pool update that reboots nodes. This can take several minutes.

To resolve this issue:

1.  Verify the `ImageDigestMirrorSet` is applied:

    ```terminal
    $ oc get imagedigestmirrorset rhoai-mirror -o yaml
    ```

2.  Check that machine config pools have finished updating:

    ```terminal
    $ oc get mcp
    ```

    All pools should show `UPDATED=True` and `DEGRADED=False`.

3.  If pools are still updating, wait for completion:

    ```terminal
    $ oc wait mcp master worker --for=condition=Updated=True --timeout=600s
    ```


KServe controller pod stuck in CrashLoopBackOff or Pending
:   The KServe controller manager pod does not reach a Running state.

To resolve this issue:

1.  Check the pod logs for a detailed error message:

    ```terminal
    $ oc logs -n redhat-ods-applications deployment/kserve-controller-manager --tail=50
    ```

2.  Verify that cluster resources are available:

    ```terminal
    $ oc describe nodes | grep -E "Allocatable|Allocated"
    ```

3.  Wait for webhooks to initialize. This might take 1 to 2 minutes:

    ```terminal
    $ oc get pods -n redhat-ods-applications | grep webhook
    ```

4.  Restart the KServe controller:

    ```terminal
    $ oc rollout restart deployment/kserve-controller-manager -n redhat-ods-applications
    ```


Gateway shows PROGRAMMED=False
:   A missing or misconfigured Gateway resource is the most common cause. Check istiod logs for errors:

```terminal
$ oc logs deploy/istiod -n istio-system | grep gateway
```

Verify the Gateway resource exists and inspect its status conditions:

```terminal
$ oc get gateway -n openshift-ingress -o wide
$ oc describe gateway openshift-ai-inference -n openshift-ingress
```

Check the status conditions for messages about missing references, unresolved listeners, or failed address assignment.

`LLMInferenceService` shows `RefsInvalid`
:   The `LLMInferenceService` status shows `RefsInvalid` with a message about a non-existent gateway.

When `router.gateway: {}` is empty, the controller defaults to the gateway named `openshift-ai-inference` in the `openshift-ingress` namespace.

To resolve this issue, verify that the Helm chart created the gateway, or specify the gateway explicitly:

```yaml
router:
  gateway:
    refs:
    - name: <my_gateway_name>
      namespace: redhat-ods-applications
```

where:

`<my_gateway_name>`
:   Specifies the name of your custom gateway resource.

Inference requests return 503 Service Unavailable
:   Verify all inference service pods are running:

```terminal
$ oc get pods -n llm-inference
```

Check that the inference service has a valid endpoint:

```terminal
$ oc get llmisvc -n llm-inference
```
