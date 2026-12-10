---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Configure AutoRAG managed pipelines for MaaS self-signed certificates {#configure-autorag-maas-self-signed-certificate}

Add the OpenShift ingress router CA to a project’s Data Science Pipelines Application \(DSPA\) so AutoRAG managed pipelines can connect to a MaaS endpoint that uses a self-signed certificate.

## Prerequisites

-   You have cluster administrator access to the OpenShift cluster.
-   You have installed the OpenShift CLI \(`oc`\).
-   You know the namespace and name of the DSPA used by the AutoRAG project.
-   The MaaS endpoint uses a certificate signed by the cluster’s OpenShift ingress router CA.

## About this task

For the general DSPA certificate procedure and its managed ConfigMap behavior, see [Enable pipeline servers to connect to secured endpoints](https://docs.redhat.com/en/documentation/red_hat_openshift_ai_self-managed/3.6/html/installing_and_uninstalling_openshift_ai_self-managed/working-with-certificates_certs#configuring-a-certificate-for-pipelines_certs). This task adds the AutoRAG-specific router-CA extraction and reconciliation commands.

## Procedure

1.  Set the namespace and DSPA name:

    ```terminal
    $ NAMESPACE="<dspa_namespace>"
    $ DSPA_NAME="<dspa_name>"
    $ CONFIGMAP_NAME="disco-cert-${DSPA_NAME}-ca-bundle"
    ```

2.  Extract the OpenShift ingress router CA certificate:

    ```terminal
    $ oc get secret router-ca -n openshift-ingress-operator \
        -o jsonpath='{.data.tls\.crt}' | base64 -d > maas-ingress-ca.crt
    ```

3.  Create a ConfigMap that contains the CA certificate:

    ```terminal
    $ oc create configmap "$CONFIGMAP_NAME" -n "$NAMESPACE" \
        --from-file=ca-bundle.crt=maas-ingress-ca.crt \
        --dry-run=client -o yaml | oc apply -f -
    ```

4.  Configure the DSPA to use the ConfigMap:

    ```terminal
    $ oc patch dspa "$DSPA_NAME" -n "$NAMESPACE" --type=merge -p \
        '{"spec":{"apiServer":{"cABundle":{"configMapName":"'"$CONFIGMAP_NAME"'","configMapKey":"ca-bundle.crt"}}}}'
    ```

    If the DSPA already references a CA bundle, merge the ingress router CA with the existing bundle instead of replacing it.

5.  Trigger DSPA reconciliation:

    ```terminal
    $ oc annotate dspa "$DSPA_NAME" -n "$NAMESPACE" \
        "disco-cert/refresh=$(date +%s)" --overwrite
    ```

    Changes to the ConfigMap alone might not trigger reconciliation.


## Verification

-   Confirm that the DSPA references the new ConfigMap:

    ```terminal
    $ oc get dspa "$DSPA_NAME" -n "$NAMESPACE" \
        -o jsonpath='{.spec.apiServer.cABundle.configMapName}{"\n"}'
    ```

-   Create a new AutoRAG run and verify that model discovery and the MaaS-dependent pipeline stages connect without TLS certificate errors.

## Next steps

-   [Create an AutoRAG optimization run](creating-autorag-optimization-run.md)

## Additional resources

-   [Enable pipeline servers to connect to secured endpoints](https://docs.redhat.com/en/documentation/red_hat_openshift_ai_self-managed/3.6/html/installing_and_uninstalling_openshift_ai_self-managed/working-with-certificates_certs#configuring-a-certificate-for-pipelines_certs)
