---
$schema: urn:oasis:names:tc:dita:xsd:reference.xsd
---

# Example Dockerfile for a Training Operator PyTorch training script {#ref-example-dockerfile-for-a-kfto-pytorch-training-script}

You can use this example Dockerfile to include the training script in a custom training image.

```
FROM registry.redhat.io/rhoai/odh-training-cuda128-torch28-py312-rhel9:v3.0
WORKDIR /workspace
COPY train.py /workspace/train.py
CMD ["python", "train.py"]
```

This example copies the training script to the default PyTorch image, and runs the script.

For more information about how to use this Dockerfile to include the training script in a custom container image, see [Creating a custom training image](creating-a-custom-training-image.md).
