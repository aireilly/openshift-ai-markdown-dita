---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Configure external vector database access for AutoRAG testing {#configure-autorag-playground-external-vector-db}

Configure network egress and CA trust so **Try this pattern** can connect to a Milvus or PGVector database that is reachable through an external LoadBalancer endpoint.

## Prerequisites

-   An AutoRAG optimization run has completed successfully in a project.
-   The run’s vector database is external to the OpenShift AI cluster or is exposed through an external LoadBalancer endpoint.
-   You have cluster administrator access to the OpenShift cluster.
-   You have installed the OpenShift CLI \(`oc`\).
-   You know the AutoRAG namespace, the vector database IP address or CIDR, the destination port, and the CA certificate for the database connection.

## Procedure

1.  Create a NetworkPolicy that allows the AutoRAG user interface to reach the external vector database:

    ```yaml
    apiVersion: networking.k8s.io/v1
    kind: NetworkPolicy
    metadata:
      name: autorag-allow-external-vector-db
      namespace: <AutoRAG_namespace>
    spec:
      podSelector:
        matchLabels:
          deployment: autorag-ui
      policyTypes:
        - Egress
      egress:
        - to:
            - ipBlock:
                cidr: <vector_database_ip>/32
          ports:
            - port: <vector_database_port>
              protocol: TCP
    ```

    Replace `<vector_database_ip>` with a resolved IP address for the LoadBalancer endpoint and `<vector_database_port>` with the database port. For multiple addresses, add one `ipBlock` entry for each address or use the smallest accurate CIDR.

    `namespaceSelector` and `podSelector` cannot select traffic to an external LoadBalancer address. Update the `ipBlock` value if the LoadBalancer IP changes; a pinned address can become stale.

2.  Apply the NetworkPolicy:

    ```terminal
    $ oc apply -f autorag-allow-external-vector-db.yaml
    ```

3.  Add the CA certificate to the run’s vector-database connection. Use the key that matches the database provider:

    ```terminal
    $ oc set data "secret/<vector_database_secret>" -n "<project_namespace>" \
        --from-file=MILVUS_CA_CERT=/path/to/ca.crt
    ```

    For PGVector, use `PGVECTOR_CA_CERT` instead of `MILVUS_CA_CERT`. Per-connection CA trust is the recommended default because it affects only the selected AutoRAG connection.

4.  Optional: If the same CA must be trusted by multiple OpenShift AI components, export the current custom CA bundle from the DSCI object:

    ```terminal
    $ oc get dsci "<dsci_name>" \
        -o jsonpath='{.spec.trustedCABundle.customCABundle}' > current-ca-bundle.pem
    ```

5.  Optional: Combine the current bundle and the new CA certificate, separating every PEM block with a newline.

6.  Optional: Patch the DSCI object with the merged bundle, for example:

    ```yaml
    spec:
      trustedCABundle:
        customCABundle: |
          <merged_CA_bundle>
    ```

7.  Optional: Confirm that the updated certificate is present in the `odh-trusted-ca-bundle` and `odh-kserve-custom-ca-bundle` ConfigMaps in the AutoRAG namespace.

8.  Optional: Restart the AutoRAG user interface:

    ```terminal
    $ oc rollout restart deployment/autorag-ui -n "<AutoRAG_namespace>"
    ```

    The AutoRAG user interface mounts the trusted CA bundle with `subPath`, so a running pod does not automatically receive an updated ConfigMap.


## Verification

-   Open the completed AutoRAG run, select **Try this pattern** for the selected pattern, and submit a question.
-   The request reaches the vector database and returns an answer without a missing CA certificate or connectivity error.

## Additional resources

-   [Evaluate AutoRAG results](evaluating-autorag-results.md)
-   [Download an AutoRAG starter kit](download-autorag-starter-kit.md)
-   [Establish cluster-wide trust for a certificate](https://docs.redhat.com/en/documentation/red_hat_openshift_ai_self-managed/3.6/html/installing_and_uninstalling_openshift_ai_self-managed/working-with-certificates_certs#adding-certificates-to-a-cluster-ca-bundle_certs)
