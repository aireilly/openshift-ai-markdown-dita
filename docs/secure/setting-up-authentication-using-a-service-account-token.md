---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Set up authentication using a service account token {#setting-up-authentication-using-a-service-account-token}

If you plan to use a service account token to communicate with models deployed on the OpenShift AI model serving platform, you can create a service account and generate an authentication token.

## About this task

The service account provides the identity for the NeMo Guardrails pod to authenticate API requests to internal model serving endpoints.

## Procedure

1.  In the same namespace that you plan to deploy the NeMo Guardrails service, create a service account for the NeMo Guardrails service:

    ```terminal
    $ cat <<EOF | oc apply -f -
    apiVersion: v1
    kind: ServiceAccount
    metadata:
      name: nemo-guardrails-service-account
    EOF
    ```

2.  Create a role binding to grant the service account permissions to access deployed models:

    ```terminal
    $ cat <<EOF | oc apply -f -
    kind: RoleBinding
    apiVersion: rbac.authorization.k8s.io/v1
    metadata:
      name: nemo-guardrails-service-account-view
    subjects:
      - kind: ServiceAccount
        name: nemo-guardrails-service-account
    roleRef:
      apiGroup: rbac.authorization.k8s.io
      kind: ClusterRole
      name: view
    EOF
    ```

    The configured role binding grants the service account `view` permissions within the namespace, allowing NeMo Guardrails to discover and communicate with model serving endpoints.

3.  Create a secret containing an API token for the service account:

    ```terminal
    $ oc create secret generic api-token-secret \
      --from-literal=token=$(oc create token nemo-guardrails-service-account --duration=336h)
    ```

    In the example, the token duration is set to 336 hours, which is 2 weeks time. Adjust this value based on your security requirements.
