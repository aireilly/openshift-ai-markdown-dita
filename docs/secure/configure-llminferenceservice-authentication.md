---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Configure authentication for LLMInferenceService resources {#configure-llminferenceservice-authentication}

Configure platform authentication for `LLMInferenceService` resources in Red Hat OpenShift AI 3.0 and later. Platform authentication through Red Hat Connectivity Link is enabled by default when Red Hat Connectivity Link is installed. You can deploy Distributed Inference with llm-d without platform authentication by setting `security.opendatahub.io/enable-auth: "false"` on each `LLMInferenceService`.

## Prerequisites

-   You have `LLMInferenceService` resources deployed or plan to create them.
-   You have access to projects containing `LLMInferenceService` resources.

## About this task

!!! note
    Red Hat Connectivity Link is required for platform authentication, not for every Distributed Inference with llm-d deployment. If Red Hat Connectivity Link is not installed, the `DataScienceCluster` shows an informational warning that platform authentication is unavailable. You can still deploy `LLMInferenceService` resources when you disable authentication on each resource.

## Procedure

1.  To disable platform authentication, annotate the `LLMInferenceService`:

    Use this method when you do not want Red Hat Connectivity Link to enforce authentication on the inference endpoint, such as when Red Hat Connectivity Link is not installed or you secure access outside the platform layer.

    ```terminal
    $ oc annotate llminferenceservice <LLMISVC-NAME> -n <LLMISVC-NAMESPACE> security.opendatahub.io/enable-auth='false'
    ```

    Replace *&lt;LLMISVC-NAME&gt;* with your `LLMInferenceService` name and *&lt;LLMISVC-NAMESPACE&gt;* with your project namespace.

    Alternatively, to disable platform authentication before the first deployment, include the annotation in the `LLMInferenceService` manifest:

    ```yaml
    apiVersion: serving.kserve.io/v1alpha1
    kind: LLMInferenceService
    metadata:
      name: <LLMISVC-NAME>
      annotations:
        security.opendatahub.io/enable-auth: "false"
    spec:
      ...
    ```

    When platform authentication is disabled, inference requests are not validated by Red Hat Connectivity Link. If the endpoint is exposed outside a trusted environment, secure it through your own gateway, load balancer, or network controls.

2.  To configure platform authentication with ServiceAccount tokens, complete the following steps:

    Before you use this method, install and configure Red Hat Connectivity Link as described in [Configuring authentication for Distributed Inference with llm-d using Red Hat Connectivity Link](configuring-authentication-for-llmd.md).

    1.  Create a `ServiceAccount`:

        ```yaml
        apiVersion: v1
        kind: ServiceAccount
        metadata:
          name: my-llmisvc-sa
          namespace: <my-project>
        ```

    2.  Create a `Role` with `get` permission:

        ```yaml
        apiVersion: rbac.authorization.k8s.io/v1
        kind: Role
        metadata:
          name: my-llmisvc-role
          namespace: <my-project>
        rules:
        - apiGroups: ["serving.kserve.io"]
          resources: ["llminferenceservices"]
          resourceNames: ["<my-llm-name>"]
          verbs: ["get"]
        ```

    3.  Create a `RoleBinding`:

        ```yaml
        apiVersion: rbac.authorization.k8s.io/v1
        kind: RoleBinding
        metadata:
          name: my-llmisvc-rolebinding
          namespace: <my-project>
        subjects:
        - kind: ServiceAccount
          name: my-llmisvc-sa
        roleRef:
          apiGroup: rbac.authorization.k8s.io
          kind: Role
          name: my-llmisvc-role
        ```

    4.  Update your client applications to include the `Authorization` header:

        ```terminal
        $ TOKEN=$(oc create token my-llmisvc-sa -n <my-project>)
        $ curl -H "Authorization: Bearer $TOKEN" https://<model-url>/v2/models/...
        ```


## Verification

-   Verify `LLMInferenceService` resources are ready:

    ```terminal
    $ oc get llminferenceservices --all-namespaces
    ```

    All `LLMInferenceService` resources display a `Ready` status.

-   If you disabled platform authentication, confirm the annotation value:

    ```terminal
    $ oc get llminferenceservice <LLMISVC-NAME> -n <LLMISVC-NAMESPACE> -o jsonpath='{.metadata.annotations.security\.opendatahub\.io/enable-auth}'
    ```

    The command returns `false`.

-   If you use platform authentication, test an inference request with a token:

    ```terminal
    $ TOKEN=$(oc create token my-llmisvc-sa -n <my-project>)
    $ curl -H "Authorization: Bearer $TOKEN" https://<model-url>/v2/models/... -d '<test-data>'
    ```

    The command returns `HTTP 200` with valid inference results.


!!! note
    In Red Hat OpenShift AI 3.0 and later, platform authentication for `LLMInferenceService` is enabled by default when Red Hat Connectivity Link is installed. Applications that attempt to connect without a valid token receive HTTP 403 Forbidden responses unless you disable platform authentication on the resource. ServiceAccount tokens are cluster-scoped. If you need credentials that work across multiple clusters, use an external identity provider through Red Hat Connectivity Link or secure access outside the platform layer.
