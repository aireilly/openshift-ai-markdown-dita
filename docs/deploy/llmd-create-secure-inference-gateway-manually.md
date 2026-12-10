---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Create a secure inference gateway manually on OpenShift Container Platform {#llmd-create-secure-inference-gateway-manually}

To restrict the namespaces that can attach routes to the inference gateway, disable the default Gateway that the Helm chart creates and create a Gateway manually with `allowedRoutes.namespaces.from: Selector`.

## Prerequisites

-   The Helm chart created a default Gateway.

## Procedure

1.  Re-run the Helm chart with the Gateway creation disabled:

    ```terminal
    $ helm upgrade --install rhoai \
        oci://registry.redhat.io/rhai/rhai-on-openshift-chart:v3.5 \
        -n rhoai-gitops --create-namespace \
        --set profile=rhaii \
        --set operator.type=rhoai \
        --set operator.rhoai.olm.channel=3.5-stable \
        --set components.kserve.gateway.create=false
    ```

2.  Create the Gateway resource with restricted namespace access:

    ```yaml
    apiVersion: gateway.networking.k8s.io/v1
    kind: Gateway
    metadata:
      name: openshift-ai-inference
      namespace: openshift-ingress
      labels:
        istio.io/rev: openshift-gateway
    spec:
      gatewayClassName: openshift-ai-inference
      listeners:
      - name: https
        port: 443
        protocol: HTTPS
        allowedRoutes:
          namespaces:
            from: Selector
            selector:
              matchLabels:
                inference-gateway-access: "true"
        tls:
          mode: Terminate
          certificateRefs:
          - name: openshift-ai-inference-tls
    ```

    The `allowedRoutes.namespaces.from: Selector` setting restricts route attachment to only namespaces labeled with `inference-gateway-access=true`, preventing unauthorized services from attaching routes to this gateway.

3.  Label the namespaces that need to attach routes to the gateway:

    ```terminal
    $ oc label ns openshift-ingress inference-gateway-access=true
    ```

    To label all namespaces that contain `LLMInferenceService` workloads, run the following command:

    ```terminal
    $ oc get llminferenceservice -A \
      -o jsonpath='{range .items[*]}{.metadata.namespace}{"\n"}{end}' \
      | sort -u \
      | xargs -I{} oc label ns {} inference-gateway-access=true --overwrite
    ```

4.  Apply the Gateway resource:

    ```terminal
    $ oc apply -f openshift-ai-inference.yaml
    ```

5.  Verify the gateway is ready:

    ```terminal
    $ oc get gateway openshift-ai-inference -n openshift-ingress -o wide
    ```

    Wait until `PROGRAMMED` shows `True`.


## Verification

1.  Verify the gateway pod is running:

    ```terminal
    $ oc get pods -n openshift-ingress \
      -l gateway.networking.k8s.io/gateway-name=openshift-ai-inference
    ```
