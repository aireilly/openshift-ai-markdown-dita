---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Manage EPP scheduler configuration during RHOAI 3.4 to 3.5 upgrades {#upgrading-epp-scheduler-configuration-rhoai-3-5}

When upgrading from RHOAI 3.4 to RHOAI 3.5, the system handles EPP scheduler configuration changes automatically based on whether you have custom scheduler configuration. You can choose to adopt the new RHOAI 3.5 optimized defaults or retain your existing RHOAI 3.4 configuration.

## Prerequisites

-   You are upgrading from RHOAI 3.4 to RHOAI 3.5.
-   You have cluster administrator privileges or namespace administrator privileges for the namespace where LLM inference services are deployed.
-   You have existing `LLMInferenceService` resources deployed in RHOAI 3.4.

During the RHOAI 3.4 to 3.5 upgrade, the system applies the following automatic behavior:

-   **LLMInferenceService resources with no custom scheduler configuration**: These services automatically adopt the RHOAI 3.5 default configuration \(4 scorers with weights 2:2:3:2\) during the next reconciliation cycle after upgrade.
-   **LLMInferenceService resources with custom scheduler configuration**: These services preserve their existing custom configuration. The system does not automatically change custom configurations during upgrade.

The RHOAI 3.4 default used two scorers \(`queue-scorer` and `prefix-cache-scorer` with weights 2:3\). The RHOAI 3.5 default adds two additional scorers \(`kv-cache-utilization-scorer` and `no-hit-lru-scorer`\) for improved performance.

## Procedure

1.  Before upgrading, identify which LLM inference services have custom scheduler configuration:

    ```terminal
    $ oc get llmisvc -A -o json | jq -r '.items[] | select(.spec.router.scheduler.config != null) | .metadata.name'
    ```

    This command lists all LLM inference services with custom scheduler configuration. Services not listed will automatically adopt the RHOAI 3.5 defaults after upgrade.

2.  Upgrade RHOAI from 3.4 to 3.5 following the standard upgrade procedure.

3.  After the upgrade completes, verify which scheduler configuration is active for your services by following the verification procedure in [Verify active EPP scheduler configuration](verifying-epp-scheduler-configuration.dita).

4.  **Optional:** To adopt the RHOAI 3.5 optimized defaults for services with custom configuration:

    1.  Remove the custom scheduler configuration from the `LLMInferenceService` spec:

        ```terminal
        $ oc patch llmisvc <service_name> -n <namespace> --type=json \
          -p '[{"op": "remove", "path": "/spec/router/scheduler/config"}]'
        ```

    2.  Wait for reconciliation to occur \(typically within 5 minutes\), or restart the EPP pod to apply changes immediately:

        ```terminal
        $ oc delete pod <epp_pod_name> -n <namespace>
        ```

    3.  Verify the new default configuration is active by querying EPP metrics.

5.  **Optional:** To restore RHOAI 3.4 default configuration for services that auto-adopted RHOAI 3.5 defaults:

    1.  Create a YAML file with the RHOAI 3.4 scheduler configuration:

        ```yaml
        apiVersion: serving.kserve.io/v1alpha1
        kind: LLMInferenceService
        metadata:
          name: <service_name>
          namespace: <namespace>
        spec:
          # ...
          model:
            uri: hf://<model_uri>
            name: <model_name>
          # ...
          router:
            scheduler:
              config:
                inline:
                  apiVersion: llm-d.ai/v1alpha1
                  kind: EndpointPickerConfig
                  plugins:
                    - type: queue-scorer
                    - type: prefix-cache-scorer
                  schedulingProfiles:
                  - name: default
                    plugins:
                    - pluginRef: queue-scorer
                      weight: 2
                    - pluginRef: prefix-cache-scorer
                      weight: 3
        ```

    2.  Apply the configuration:

        ```terminal
        $ oc apply -f <llm_service_yaml>
        ```


## Verification

-   Verify the active scheduler configuration by following the procedure in [Verify active EPP scheduler configuration](verifying-epp-scheduler-configuration.dita).
-   Monitor inference service performance metrics to confirm the scheduler configuration is behaving as expected.
