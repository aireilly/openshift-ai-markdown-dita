---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Configure PVC storage for LM-Eval results {#using-pvcs-as-storage}

To use a PVC as storage for the `LMEvalJob` results, you can use either managed PVCs or existing PVCs. Managed PVCs are managed by the TrustyAI operator. Existing PVCs are created by the end-user before the `LMEvalJob` is created.

## Prerequisites

-   You have logged in to Red Hat OpenShift AI.
-   Your cluster administrator has installed OpenShift AI and enabled the TrustyAI service for the project where the models are deployed.

**Managed PVCs**

To create a managed PVC, specify its size. The managed PVC is named `<job-name>-pvc` and is available after the job finishes. When the `LMEvalJob` is deleted, the managed PVC is also deleted.

## About this task

!!! note
    If both managed and existing PVCs are referenced in outputs, the TrustyAI operator defaults to the managed PVC.

## Procedure

1.  Enter the following code:

    ```
    apiVersion: trustyai.opendatahub.io/v1alpha1
    kind: LMEvalJob
    metadata:
      name: evaljob-sample
    spec:
      # other fields omitted ...
      outputs:
        pvcManaged:
          size: 5Gi
    ```

    **Notes on the code** \* `outputs` is the section for specifying custom storage locations \* `pvcManaged` will create an operator-managed PVC \* `size` \(compatible with standard PVC syntax\) is the only supported value

    \+ **Existing PVCs**

    \+ To use an existing PVC, pass its name as a reference. The PVC must exist when you create the `LMEvalJob`. The PVC is not managed by the TrustyAI operator, so it is available after deleting the `LMEvalJob`.

2.  Create a PVC. An example is the following:

    ```
    apiVersion: v1
    kind: PersistentVolumeClaim
    metadata:
      name: "my-pvc"
    spec:
      accessModes:
        - ReadWriteOnce
      resources:
        requests:
          storage: 1Gi
    ```

3.  Reference the new PVC from the `LMEvalJob`.

    ```
    apiVersion: trustyai.opendatahub.io/v1alpha1
    kind: LMEvalJob
    metadata:
      name: evaljob-sample
    spec:
      # other fields omitted ...
      outputs:
        pvcName: "my-pvc"
    ```
