---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Limited-support runtime state and backward compatibility {#unsupported-runtime-state}

The acceptance annotation persists when you disable and re-enable limited-support runtimes, preventing repeated risk acknowledgment prompts. Existing custom runtimes without support status annotations continue to work without modification.

OpenShift AI manages limited-support runtime state through persistent annotations and backward-compatible defaults. Understanding state persistence and backward compatibility helps you support runtimes across enable/disable cycles and upgrade to new OpenShift AI versions.

**Acceptance state persistence**

When you accept a limited-support runtime by using the Dashboard or GitOps, the `opendatahub.io/unsupported-status-accepted` annotation is set to `"true"` on the resource. This annotation persists through the following operations:

-   Disabling the runtime via the Dashboard toggle
-   Re-enabling the runtime via the Dashboard toggle
-   OpenShift AI operator upgrades
-   Cluster maintenance and restarts

The acceptance lifecycle works as follows:

1.  **Initial enable**: You toggle the runtime to enabled. The risk acceptance modal is displayed.
2.  **Accept risk**: You check "I understand" and click **Enable**. The annotation `opendatahub.io/unsupported-status-accepted: "true"` is added.
3.  **Disable runtime**: You toggle the runtime to disabled. The acceptance annotation remains `"true"`.
4.  **Re-enable runtime**: You toggle the runtime back to enabled. No modal is displayed because the annotation is still `"true"`.

This persistence reduces administrative burden and avoids repeated acceptance workflows for temporarily disabled runtimes.

**Lifecycle management considerations**

When managing limited-support runtimes over time, consider:

**Disabling for maintenance**
:   If you disable a limited-support runtime for cluster maintenance or troubleshooting, you can re-enable it without re-accepting the risk modal.

**Support window expiration**
:   The acceptance annotation does not automatically expire when the 1-month support window ends. You remain responsible for tracking support expiration and planning migrations to newer fast builds or GA runtimes.

**Removing acceptance**
:   To revoke acceptance and hide the runtime, remove the `opendatahub.io/unsupported-status-accepted` annotation or set it to `"false"`:

    ```terminal
    $ oc annotate servingruntime <runtime-name> \
      opendatahub.io/unsupported-status-accepted-
    ```

**Backward compatibility for existing custom runtimes**

The support status annotations are purely additive. Runtimes without the `opendatahub.io/support-status` annotation are treated as supported \(visible\) by default.

This ensures backward compatibility for:

**Custom runtimes created before OpenShift AI 3.5**
:   Existing custom ServingRuntime and LLMInferenceServiceConfig resources without support status annotations continue to function and remain visible. No changes are required to maintain existing runtimes.

**User-created runtimes**
:   When you add a new custom runtime via the Dashboard or GitOps, do not include the `opendatahub.io/support-status` annotation unless you specifically want to mark it as unsupported and require acceptance.

**Default visibility behavior**
:   Absence of the `support-status` annotation is equivalent to `support-status: supported`. The runtime is visible without requiring acceptance.

**When to add annotations to custom runtimes**

Add the support status annotations to a custom runtime only when:

-   You want to mark a user-created runtime as unsupported and require administrator acceptance before it becomes visible.
-   You are building an internal fast-build process and want to apply the same gating workflow as Red Hat-provided fast builds.
-   You have organizational policies requiring risk acceptance for experimental or community-maintained runtimes.

For standard custom runtimes that should be immediately visible, omit the annotations entirely.

**GitOps state management**

When managing limited-support runtimes via GitOps:

-   The acceptance annotation is declarative and stored in your Git repository.
-   Git commit history provides an auditable trail of acceptance decisions.
-   Removing the annotation from your manifest and syncing will revert the runtime to a hidden state.
-   Adding the annotation back and syncing will make the runtime visible again without Dashboard interaction.

Example of revoking acceptance via GitOps:

**Before \(accepted state\)**

```yaml
metadata:
  annotations:
    opendatahub.io/support-status: unsupported
    opendatahub.io/unsupported-status-accepted: "true"
```

**After \(revoked state\)**

```yaml
metadata:
  annotations:
    opendatahub.io/support-status: unsupported
    # unsupported-status-accepted annotation removed
```

After syncing, the runtime becomes hidden from data scientists.

## Additional resources

-   [Understanding limited-support runtime visibility and gating](unsupported-runtime-visibility.md)
-   [Adding a custom model-serving runtime](adding-a-custom-model-serving-runtime.dita)
