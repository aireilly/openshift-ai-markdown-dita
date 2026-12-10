---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Kubeflow Trainer {#new-feature-3-6-ga-tls-profile-support-for-kubeflow-trainer}

Kubeflow Trainer in Red Hat OpenShift AI 3.6 includes the following new features and enhancements.

TLS profile support for Kubeflow Trainer
:   In Red Hat OpenShift AI 3.6, Kubeflow Trainer supports TLS minimum versions, cipher suites, and named groups, including X25519 and X25519MLKEM768, to align its TLS settings with your cluster’s security policy. The Trainer Operator applies the effective OpenShift TLS security profile to Trainer’s metrics, webhook, and status endpoints and automatically rolls the Trainer deployment when the profile changes.
