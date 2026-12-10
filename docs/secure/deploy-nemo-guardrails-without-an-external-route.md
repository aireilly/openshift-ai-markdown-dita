---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Deploy NeMo Guardrails without an external route {#GUID-fd3b9dfd-0969-4949-811c-2ef877906b36}

Deploy NeMo Guardrails as a cluster-internal service, so that the operator does not create an external route to the guardrails server.

## Prerequisites

-   You have deployed a model on the model-serving platform that you want to add guardrails to.
-   You have created a `ConfigMap` that contains your NeMo Guardrails configuration, as described in [configuring-nemo-guardrails-basic-deployment.md](configuring-nemo-guardrails-basic-deployment.md).
-   You have permissions to create the `NemoGuardrails` custom resource in your project namespace.

## About this task

By default, the operator creates an external route for every NeMo Guardrails deployment. If a gateway such as Models-as-a-Service \(MaaS\) or a service mesh manages client access, that route is unused and increases the externally reachable surface of your deployment. Set `spec.exposeRoute` to `false` to prevent the operator from creating the external route.

The internal service remains available in both cases, so in-cluster clients continue to reach the guardrails server at its service address.

You can apply the `spec.exposeRoute` setting to an existing deployment. If you set `spec.exposeRoute` to `false` on a custom resource that already has a route, the operator deletes that route during the next reconciliation. To restore external access later, set the field back to `true`, and the operator re-creates the route.

## Procedure

1.  Create the `nemo-internal` NeMo Guardrails custom resource with `spec.exposeRoute` set to `false`:

    ```terminal
    $ cat <<EOF | oc apply -f -
    apiVersion: trustyai.opendatahub.io/v1alpha1
    kind: NemoGuardrails
    metadata:
      name: nemo-internal
      annotations:
        security.opendatahub.io/enable-auth: 'true'
    spec:
      exposeRoute: false
      nemoConfigs:
        - name: nemo-simple-config
          configMaps:
            - nemo-simple-config
    EOF
    ```

    where:

    `spec.exposeRoute`
    :   Specifies whether the operator creates an external route. If you omit this field, it defaults to `true` and the operator creates the route.

    `security.opendatahub.io/enable-auth`
    :   Enables Kubernetes role-based authentication. Only users with `view` access to services in the NeMo Guardrails namespace can reach the server.

    `spec.nemoConfigs`
    :   Lists configurations to load. Each configuration can reference multiple `ConfigMaps`.

2.  Wait for the deployment to be ready:

    ```terminal
    $ oc get deployments nemo-internal -w
    ```

    Wait until the `READY` column shows `2/2`.


## Verification

To verify the deployment, complete the following checks:

1.  Confirm that no route exists for the deployment:

    ```terminal
    $ oc get routes -l app=nemo-internal
    ```

    The command returns `No resources found`, which confirms that the operator did not create an external route.

2.  Retrieve all pods in your current namespace:

    ```terminal
    $ oc get pods -l app=nemo-internal -o name
    ```

    For example, you have the`pod/nemo-internal-7d9f8b6c4-m8v4q` pod.

3.  Forward internal network traffic to your pod:

    ```
    oc port-forward pod/nemo-internal-7d9f8b6c4-m8v4q 8443:8443
    ```

    Leave the `oc port-forward` command running, and open a second terminal for the next check.

    !!! note
        If the deployment does not use authentication, the service listens on port 80 instead. Forward `8443:80` and use `http` in the next check.

4.  In the second terminal, send a request to the guardrails server:

    ```terminal
    $ curl -k -X POST https://localhost:8443/v1/chat/completions -H "Content-Type: application/json" -H "Authorization: Bearer $(oc whoami -t)" -d '{"model": "<model_name>", "messages":[{"role":"user","content":"What is the capital of France?"}]}'
    ```

    where `<model_name>` specifies the name of your deployed model, for example, `phi3`.

    The response includes the answer from the LLM, which confirms that the guardrails server is reachable without an external route. Press `Ctrl+C` in the first terminal to stop forwarding the port.

    !!! note
        The  `curl` utility requires the `-k` option because the certificate of the service is issued for its internal address, not for `localhost`. Applications in the cluster connect to the internal service address directly.


## Additional resources

-   [NeMo Guardrails custom resource configuration reference](nemo-guardrails-custom-resource-configuration-reference.md)
