---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Configure TLS for Models-as-a-Service {#configure-tls-for-maas}

To enable secure authentication and authorization for model endpoints, you must configure TLS communication between `Authorino` and the Models-as-a-Service \(MaaS\) API service.

## Prerequisites

-   You have installed the Red Hat Connectivity Link Operator and created a `Kuadrant` custom resource.
-   You have access to OpenShift CLI \(`oc`\).
-   You have cluster administrator privileges for the OpenShift cluster where OpenShift AI is installed.

## Procedure

1.  Annotate the `Authorino` service to enable service serving certificate generation in OpenShift:

    ```terminal
    $ oc annotate service authorino-authorino-authorization \
      -n kuadrant-system \
      service.beta.openshift.io/serving-cert-secret-name=authorino-server-cert \
      --overwrite
    ```

    The service-ca-operator generates a TLS certificate signed by the cluster service CA and stores it in the `authorino-server-cert` secret.

2.  Patch the `Authorino` custom resource to enable the TLS listener:

    ```terminal
    $ oc patch authorino authorino -n kuadrant-system --type=merge --patch '
    {
      "spec": {
        "listener": {
          "tls": {
            "enabled": true,
            "certSecretRef": {
              "name": "authorino-server-cert"
            }
          }
        }
      }
    }'
    ```

    `Authorino` uses the generated certificate for inbound TLS communication.

3.  Configure the `Authorino` deployment with environment variables for TLS certificate validation:

    ```terminal
    $ oc -n kuadrant-system set env deployment/authorino \
      SSL_CERT_FILE=/etc/ssl/certs/openshift-service-ca/service-ca-bundle.crt \
      REQUESTS_CA_BUNDLE=/etc/ssl/certs/openshift-service-ca/service-ca-bundle.crt
    ```

    The cluster CA bundle is automatically populated by the service-ca-operator in OpenShift.

4.  Annotate your `Gateway` resource to enable automatic TLS configuration:

    ```terminal
    $ oc annotate gateway maas-default-gateway \
      -n openshift-ingress \
      security.opendatahub.io/authorino-tls-bootstrap="true" \
      --overwrite
    ```

    The MaaS controller detects this annotation and creates an `EnvoyFilter` resource that configures the Envoy proxy to use TLS when communicating with `Authorino`.


## Verification

-   Verify that the `Authorino` service has the serving certificate annotation:

    ```terminal
    $ oc get service authorino-authorino-authorization \
      -n kuadrant-system \
      -o jsonpath='{.metadata.annotations.service\.beta\.openshift\.io/serving-cert-secret-name}'
    ```

    Expected output:

    ```text
    authorino-server-cert
    ```

-   Verify that the `authorino-server-cert` secret exists:

    ```terminal
    $ oc get secret authorino-server-cert -n kuadrant-system
    ```

    Expected output:

    ```text
    NAME                     TYPE                DATA   AGE
    authorino-server-cert    kubernetes.io/tls   2      5m
    ```

-   Verify that the `Authorino` CR has TLS enabled:

    ```terminal
    $ oc get authorino authorino -n kuadrant-system -o jsonpath='{.spec.listener.tls.enabled}'
    ```

    Expected output:

    ```text
    true
    ```

-   Verify that the `Authorino` deployment has the TLS certificate environment variables configured:

    ```terminal
    $ oc get deployment/authorino -n kuadrant-system -o jsonpath='{.spec.template.spec.containers[0].env[?(@.name=="SSL_CERT_FILE")].value}'
    ```

    Expected output:

    ```text
    /etc/ssl/certs/openshift-service-ca/service-ca-bundle.crt
    ```

-   Verify that the `Gateway` has the TLS bootstrap annotation:

    ```terminal
    $ oc get gateway maas-default-gateway -n openshift-ingress \
      -o jsonpath='{.metadata.annotations.security\.opendatahub\.io/authorino-tls-bootstrap}'
    ```

    Expected output:

    ```text
    true
    ```


## Next steps

-   [Configure the database secret for Models-as-a-Service](configure-postgresql-secret-for-maas.md)
