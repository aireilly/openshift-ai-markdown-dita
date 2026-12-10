---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Controlled deployment troubleshooting {#troubleshooting-controlled-deployment}

If your controlled deployment is not working as expected, use the following troubleshooting steps to diagnose and resolve common issues.

-   Traffic is not splitting between versions:

    Verify that the `HTTPRoute` has weighted backend references for both versions:

    ```terminal
    $ oc get httproute -n <namespace> -o yaml
    ```

    If only one backend reference is displayed, check that both `LLMInferenceService` resources declare the same `spec.router.route.group` value and that both have `spec.router.route.weight` set.

    Verify that both versions are ready:

    ```terminal
    $ oc get llminferenceservice -n <namespace>
    ```

    A version that is not ready does not receive traffic even if its weight is nonzero.

-   The `GroupReady` condition is `False`:

    Check the condition details for the reason:

    ```terminal
    $ oc get llminferenceservice <llmisvc-name> -n <namespace> \
        -o jsonpath='{.status.conditions[?(@.type=="GroupReady")]}'
    ```

    Common reasons:

    -   `FinalizationPending`: A group member is being deleted and finalization has not completed. Wait for the deletion to finish.
    -   If the condition is absent, verify that the `group` and `weight` fields are set on the `LLMInferenceService`.
-   The `GroupDegraded` condition shows `MemberDivergence`:

    Group members declare different `spec.model.name` values. The controller excludes divergent members from the traffic split and continues routing with matching members.

    Verify the model names on all group members:

    ```terminal
    $ oc get llminferenceservice -n <namespace> \
        -o custom-columns='NAME:.metadata.name,MODEL:.spec.model.name,GROUP:.spec.router.route.group'
    ```

    Update the divergent member’s `spec.model.name` to match the other group members.

-   The canary version is not receiving traffic:

    Check that the canary weight is greater than 0:

    ```terminal
    $ oc get llminferenceservice <canary-llmisvc-name> -n <namespace> \
        -o jsonpath='{.spec.router.route.weight}'
    ```

    Verify that the canary version has ready pods. Check the `LLMInferenceService` status:

    ```terminal
    $ oc get llminferenceservice <canary-llmisvc-name> -n <namespace> \
        -o jsonpath='{.status.workloads.primary.readyReplicas}'
    ```

    Or list the pods directly:

    ```terminal
    $ oc get pods -n <namespace> -l app.kubernetes.io/name=<canary-llmisvc-name>
    ```

    If the version has zero ready pods, the gateway does not route traffic to it. Check the pod status for errors:

    ```terminal
    $ oc get pods -n <namespace> -l app.kubernetes.io/name=<canary-llmisvc-name>,app.kubernetes.io/part-of=llminferenceservice
    ```

-   The `HTTPRoute` was not created:

    Controlled deployment requires Gateway API routing. Verify that you are not using Ingress-based routing or custom `HTTPRoute` references:

    ```terminal
    $ oc get llminferenceservice <llmisvc-name> -n <namespace> -o yaml | grep -A5 router
    ```

    The `spec.router` section should include `route.group` and `route.weight` and should not include `ingress` or `route.http.refs`.

    Check the KServe controller logs for errors:

    ```terminal
    $ oc logs -n redhat-ods-applications deployment/kserve-controller-manager --tail=50
    ```

-   The old version still receives traffic after setting its weight to 0:

    Active requests on the old version complete before traffic fully shifts. Wait for in-flight requests to finish.

    Verify that the `HTTPRoute` reflects the updated weights:

    ```terminal
    $ oc get httproute -n <namespace> -o yaml
    ```

    If weights are not updated, check for errors in the KServe controller logs:

    ```terminal
    $ oc logs -n redhat-ods-applications deployment/kserve-controller-manager --tail=50
    ```

-   A stopped version is unreachable after removing the stop annotation:

    After removing the `serving.kserve.io/stop` annotation, the version must become ready before it receives traffic. Wait for the version to become ready:

    ```terminal
    $ oc wait llminferenceservice <llmisvc-name> -n <namespace> \
        --for=condition=Ready --timeout=300s
    ```

    If the version does not become ready, check the pod status for errors:

    ```terminal
    $ oc get pods -n <namespace> -l app.kubernetes.io/name=<llmisvc-name>,app.kubernetes.io/part-of=llminferenceservice
    ```

-   Validation error when creating an `LLMInferenceService` with `group` or `weight`:

    Common validation failures:

    -   `weight requires group` or `group requires weight`: Both fields must be specified together.
    -   `spec.router.route.group in body should match`: The value must be a DNS-compatible label: lowercase alphanumeric characters or hyphens, 1 to 63 characters, starting and ending with an alphanumeric character.
    -   `spec.router.route.weight in body should be less than or equal to 1000000`: The weight must be in the range 0 to 1,000,000.
    -   `traffic splitting requires Gateway API routing`: Controlled deployment requires controller-managed Gateway API routes, not Ingress routing.
    -   `traffic splitting cannot be used with custom HTTPRoute refs`: Use controller-managed routes instead of custom `HTTPRoute` references.
