---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Configure NeMo Guardrails to enforce guardrails on MCP gateway agent tool calls {#configure-nemo-guardrails-to-enforce-guardrails-on-mcp-gateway-agent-tool-calls}

You can configure the `NemoGuardrails` custom resource \(CR\) to integrate NeMo Guardrails with the Model Context Protocol \(MCP\) gateway.

## Prerequisites

-   You have installed Red Hat OpenShift AI.
-   The TrustyAI component in your OpenShift AI `DataScienceCluster` is set to `Managed`.

    Optional: If you want to deploy NeMo Guardrails in a standalone mode, set the TrustyAI component to `mCPGuardrailsOnlyMode=True`.

-   You deployed an MCP gateway with a Kubernetes `Gateway` resource in your cluster.
-   The `MCPGatewayExtension` custom resource definition \(CRD\) from RHCL MCP gateway is available, and at least one `MCPGatewayExtension` resource exists in the target namespace.
-   You installed OpenShift Service Mesh or Istio with `EnvoyFilter` support by using the `networking.istio.io/v1alpha3` API.
-   You installed the `nemo-request-guard` and `nemo-response-guard` BBR plugins in the gateway namespace.
-   You have cluster administrator permissions or sufficient RBAC permissions to create and manage `NemoGuardrails` resources in your project namespace.

!!! note
    The TrustyAI operator requires additional RBAC permissions for MCP gateway integration. These permissions are automatically provisioned during operator installation. The `nemo-guardrails-manager-role``ClusterRole` includes read-only access to `mcpgatewayextensions` and `gateways` resources for discovery, and full CRUD access to `envoyfilters` resources for managing the `mcp-sse-strip``EnvoyFilter`.

## About this task

After you apply the CR, the TrustyAI operator automatically discovers the MCP gateway and Body-Based Routing \(BBR\) plugin, then provisions an `EnvoyFilter` to route agent tool-call traffic through guardrails enforcement.

!!! important
    NeMo Guardrails integration with MCP gateway is a Technology Preview feature only. Technology Preview features are not supported with Red Hat production service level agreements \(SLAs\) and might not be functionally complete. Red Hat does not recommend using them in production. These features provide early access to upcoming product features, enabling customers to test functionality and provide feedback during the development process.

    For more information about the support scope of Red Hat Technology Preview features, see [Technology Preview Features Support Scope](https://access.redhat.com/support/offerings/techpreview/).

## Procedure

1.  Verify that the `MCPGatewayExtension` CRD is available and that resources exist in the target namespace:

    ```terminal
    $ oc get mcpgatewayextensions -n <gateway_namespace>
    ```

    Replace `<gateway_namespace>` with the namespace where the MCP gateway is deployed.

    If the command returns a list of resources, the prerequisites are met. If the command returns an error indicating the resource type is not found, install the MCP gateway CRDs.

2.  Verify that the BBR plugin `EnvoyFilter` is present in the gateway namespace:

    ```terminal
    $ oc get envoyfilters -n <gateway_namespace> -o jsonpath='{range .items[*]}{.metadata.name}{"\n"}{end}'
    ```

    Verify that at least one `EnvoyFilter` contains the BBR `ext_proc` sub-filter by inspecting its specification:

    ```terminal
    $ oc get envoyfilters -n <gateway_namespace> -o yaml | grep "envoy.filters.http.ext_proc.bbr"
    ```

    If the command returns output containing `envoy.filters.http.ext_proc.bbr`, the BBR plugin is installed.

3.  Create a `NemoGuardrails` CR with the `mcpGateway` configuration.

    Create a file named `nemoguardrails-mcp.yaml` with the following content:

    ```yaml
    apiVersion: trustyai.opendatahub.io/v1alpha1
    kind: NemoGuardrails
    metadata:
      name: <guardrails_name>
      namespace: <project_namespace>
      annotations:
        security.opendatahub.io/enable-auth: 'true'
    spec:
      nemoConfigs:
        - name: <config_name>
          configMaps:
            - <configmap_name>
      template:
        pod:
          mcpGateway:
            name: <gateway_name>
            namespace: <gateway_namespace>
    ```

    where:

    `<guardrails_name>`
    :   Specifies the name of the `NemoGuardrails` resource.

    `<project_namespace>`
    :   Specifies the namespace for the `NemoGuardrails` resource.

    `<config_name>`
    :   Specifies the name of the NeMo Guardrails configuration directory.

    `<configmap_name>`
    :   Specifies the name of the `ConfigMap` containing your NeMo Guardrails configuration files.

    `<gateway_name>`
    :   Specifies the name of the Kubernetes `Gateway` resource that the `MCPGatewayExtension` resource references in its `targetRef.name` field. The operator searches for an `MCPGatewayExtension` whose `targetRef.name` matches this value. Omit this field to use zero-config auto-discovery, which selects the first `MCPGatewayExtension` in the specified namespace.

    `<gateway_namespace>`
    :   Specifies the namespace of the `MCPGatewayExtension` resource.

    !!! note
        If you omit the `name` field under `mcpGateway`, the operator automatically discovers the first `MCPGatewayExtension` resource in the specified namespace. Use this zero-config mode when only one MCP gateway is deployed in the namespace.

4.  Apply the CR:

    ```terminal
    $ oc apply -f nemoguardrails-mcp.yaml
    ```

5.  Wait for the operator to reconcile the resource. The operator discovers the MCP gateway and BBR plugin, then provisions the `mcp-sse-strip``EnvoyFilter`. This process typically completes within 30 seconds.


## Verification

1.  Verify that the MCP gateway was discovered by inspecting the CR status:

    ```terminal
    $ oc get nemoguardrails <guardrails_name> -n <project_namespace> -o jsonpath='{.status.mcpGateway}'
    ```

    The expected output is:

    ```json
    {"mcpGatewayFound":true}
    ```

2.  Verify that the BBR plugin was detected:

    ```terminal
    $ oc get nemoguardrails <guardrails_name> -n <project_namespace> -o jsonpath='{.status.bbrPlugin}'
    ```

    The expected output is:

    ```json
    {"bbrPluginFound":true}
    ```

3.  Verify that the `mcp-sse-strip``EnvoyFilter` was created in the gateway namespace:

    ```terminal
    $ oc get envoyfilters mcp-sse-strip -n <gateway_namespace>
    ```

    The command returns the `EnvoyFilter` resource details if it was successfully provisioned.


## Troubleshooting {.section .tasktroubleshooting}

If the integration does not complete successfully, inspect the CR status fields for error information:

```terminal
$ oc get nemoguardrails <guardrails_name> -n <project_namespace> -o yaml
```

Review the `status.mcpGateway` and `status.bbrPlugin` sections for error messages. Common issues include:

-   `mcpGatewayFound: false` with an error message such as `MCP gateway not found: <name>`: The specified `MCPGatewayExtension` resource does not exist, or its `targetRef` does not resolve to an existing Kubernetes `Gateway` resource. Verify that the `MCPGatewayExtension` resource exists and that the referenced `Gateway` is deployed.
-   `mcpGatewayFound: false` with an error message such as `MCP gateway not found in namespace: <namespace>`: No `MCPGatewayExtension` resources exist in the specified namespace. Verify that the namespace is correct and that the MCP gateway is deployed.
-   `bbrPluginFound: false`: The BBR `ext_proc` plugin `EnvoyFilter` is not present in the gateway namespace. Verify that the BBR plugin is installed and that the `EnvoyFilter` contains the sub-filter `envoy.filters.http.ext_proc.bbr`.
-   `mcp-sse-strip``EnvoyFilter` not created: Both the MCP gateway and BBR plugin must be detected before the operator provisions the `EnvoyFilter`. Resolve any discovery errors first.

The operator retries discovery every 30 seconds. After you resolve the prerequisite issues, the operator automatically completes the integration on the next reconciliation cycle.

## Additional resources

-   [NeMo Guardrails integration with MCP gateway for agent tool-call enforcement](nemo-guardrails-mcp-gateway-integration-overview.md)
-   [NeMo Guardrails custom resource configuration reference](nemo-guardrails-custom-resource-configuration-reference.md)
