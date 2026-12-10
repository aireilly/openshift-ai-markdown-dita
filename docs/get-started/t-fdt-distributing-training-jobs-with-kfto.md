---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Distribute training with the Training Operator {#t-fdt-distributing-training-jobs-with-kfto}

The Training Operator is a tool for scalable distributed training of machine learning \(ML\) models created with various ML frameworks, such as PyTorch.

**NOTE:** Distributed training in OpenShift AI uses the Red Hat build of Kueue for admission and scheduling. Before you run a distributed training example in this tutorial, complete the Kueue resource setup tasks.

In your notebook environment, open the `7_distributed_training_kfto.ipynb` file and follow the instructions directly in the notebook. The instructions guide you through setting authentication, initializing the Training Operator client, and submitting a `PyTorchJob`.

You can also view the complete Python code in the `kfto-scripts/train_pytorch_cpu.py` file.

![Jupyter Notebook](../images/t-fdt-kfto-jupyter-notebook.png)

## Additional resources

-   [Set up Kueue resources](t-fdt-setting-up-kueue-resources.md)
-   [Training Operator PyTorchJob guide](https://www.kubeflow.org/docs/components/trainer/legacy-v1/user-guides/pytorch)
