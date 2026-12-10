---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Ray mode detection precedence in Feature Store {#understanding-ray-mode-detection-precedence-in-feature-store}

You can manage mode detection precedence since the Ray compute engine automatically detects the execution mode:

-   Environment Variables \(→\) KubeRay mode \(if `FEAST_RAY_USE_KUBERAY=true`\)
-   Config `kuberay_conf` \(→\) KubeRay mode
-   Config `ray_address` \(→\) Remote mode
-   Default \(→\) Local mode

!!! note
    It is recommended that you use KubeRay mode.

!!! note
    For more information about Ray compute engine usage examples, see Ray compute engine usage examples.
