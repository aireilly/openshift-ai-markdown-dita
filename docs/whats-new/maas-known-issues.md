---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Models-as-a-Service {#maas-known-issues}

Models as a Service \(MaaS\) in Red Hat OpenShift AI 3.6 has the following known issues.

Red Hat Connectivity Link caches missing dependencies and does not enforce authentication or rate limiting
:   If the Red Hat Connectivity Link \(RHCL\) operator starts before the Authorino and Limitador custom resource definitions \(CRDs\) are installed, the operator records a `MissingDependency` state at startup, skips registering its authentication and rate limiting controllers, and never re-evaluates its dependencies. This ordering is common on a fresh installation, because the required operators can be installed after you create the `Kuadrant` custom resource. In Red Hat OpenShift AI 3.6, the `DataScienceCluster` installs Red Hat OpenShift Service Mesh 3 and the Limitador operator during its reconcile, which can occur after you install the RHCL operator and create the `Kuadrant` custom resource.

    As a result, the `Kuadrant` custom resource reports `Ready=False` with reason `MissingDependency`, even though the dependencies are installed and running. The `AuthPolicy`, `RateLimitPolicy`, and `TokenRateLimitPolicy` resources that are generated for the gateway and for each `LLMInferenceService` report `Accepted=False` and are never enforced. The `MaaSSubscription` and `MaaSAuthPolicy` resources report a `Degraded` status because the policies that they create are not accepted or enforced. Model endpoints that are published through Models as a Service are therefore served without authentication or rate limiting: requests that contain no API key or an invalid API key return HTTP 200 instead of HTTP 401 or HTTP 403.

    This condition fails open. The custom resources appear to be created, but governance is not applied, and there is no automatic recovery. You must restart the RHCL operator after its dependencies are installed.

:   **Workaround:** after the dependent operators are installed, restart the RHCL operator pod in the namespace where the operator is installed:

    ```terminal
    $ oc delete pod -n <RHCL_OPERATOR_NAMESPACE> -l control-plane=controller-manager
    ```

    Use `kuadrant-system` if the operator was installed to a specific namespace, or `openshift-operators` if it was installed cluster-wide.

    After the pod restarts, verify that the `Kuadrant` custom resource is ready and that the policies are enforced:

    ```terminal
    $ oc get kuadrant kuadrant -n kuadrant-system \
      -o jsonpath='{.status.conditions[?(@.type=="Ready")].status}'
    $ oc get authpolicy,ratelimitpolicy,tokenratelimitpolicy -A \
      -o jsonpath='{range .items[*]}{.metadata.name}{"\t"}{.status.conditions[?(@.type=="Enforced")].status}{"\n"}{end}'
    ```

    The expected output is `True` for the `Kuadrant` custom resource and `Enforced=True` for each policy. Model endpoints then return HTTP 401 for requests that contain no API key and HTTP 403 for requests that contain an invalid API key.
