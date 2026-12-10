---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Configure the inference gateway on OpenShift Container Platform {#configuring-gateway-for-llmd-on-openshift}

Verify the inference gateway that the Helm chart creates automatically on OpenShift Container Platform.

## Prerequisites

-   You have installed and configured the OpenShift CLI \(`oc`\) to access your cluster.
-   You have logged in as a user with `cluster-admin` privileges.
-   Distributed Inference with llm-d infrastructure components are deployed by the Helm chart \(cert-manager, Istio, KServe\).

## About this task

The Helm chart automatically creates a `GatewayClass` and `Gateway` named `openshift-ai-inference` in the `openshift-ingress` namespace. The KServe controller generates per-workload TLS certificates for secure communication between the gateway and backend inference services.

!!! important
    The Helm chart requires you to set `allowedRoutes.namespaces.from` for the Gateway listener.

    -   Set it to `Selector` to restrict route attachment to namespaces that carry a specific label.
    -   Set it to `Same` to allow only the gateway namespace to attach routes.

    To manage the Gateway independently of the Helm chart, disable the default Gateway and create one manually as described in the following alternative procedure.

## Procedure

1.  Verify that the Helm chart created the `GatewayClass` and `Gateway`:

    ```terminal
    $ oc get gatewayclass openshift-ai-inference
    ```

    ```terminal
    $ oc get gateway openshift-ai-inference -n openshift-ingress -o wide
    ```

    Wait until `PROGRAMMED` shows `True`, indicating the gateway is ready to accept traffic.

2.  Verify that the gateway pod is running:

    ```terminal
    $ oc get pods -n openshift-ingress \
      -l gateway.networking.k8s.io/gateway-name=openshift-ai-inference
    ```

    !!! note
        If the gateway shows `Programmed: False`, check istiod logs: `oc logs deploy/istiod -n istio-system | grep gateway`. A common cause is a missing or misconfigured Gateway resource.


## Verification

Verify the gateway is configured correctly:

-   The Gateway resource exists and is `PROGRAMMED`:

    ```terminal
    $ oc get gateway openshift-ai-inference -n openshift-ingress -o wide
    ```

-   The Gateway pod is running:

    ```terminal
    $ oc get pods -n openshift-ingress -l gateway.networking.k8s.io/gateway-name=openshift-ai-inference
    ```

-   After deploying an `LLMInferenceService`, on bare metal or disconnected clusters, verify that Route discovery has populated the `status.addresses` field:

    ```terminal
    $ oc get llmisvc -n <NAMESPACE> -o jsonpath='{.items[*].status.addresses}'
    ```

    `<NAMESPACE>` specifies the namespace where your `LLMInferenceService` workloads are deployed.

    Look for entries with `origin.kind: Route`, which indicate that the controller discovered OpenShift Routes and is using them to provide external URLs.

    !!! note
        Route discovery is automatic when the inference gateway does not have externally reachable IP addresses. Routes with path-based routing are not compatible with automatic discovery. For more information, see [OpenShift Route discovery for LLMInferenceService](https://docs.redhat.com/en/documentation/red_hat_ai_inference/3.5/html-single/deploy_distributed_inference_with_llm-d_on_openshift_container_platform/index#route-discovery-llminferenceservice_llmd-on-openshift).
