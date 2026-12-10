---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Install packages and JupyterLab {#install-packages-and-jupyterlab}

To ensure reliable and secure access to supported libraries, start your model customization workflow with a JupyterLab workbench that is pre-configured with theRed Hat Python index.

When you use one of the images, both `pip` and `uv` commands are pre-configured to use the Red Hat Python index and system trust store for HTTPS.

When you run a `pip install` command, it installs the package version referenced in the Red Hat Python index, ensuring that you are installing a version of the library that is secure and reliably accessible.

For example, use the following commands to install the model customization libraries:

-   Install the data processing library:

    ```bash
    pip install docling
    ```

-   Install the synthetic data generation library:

    ```bash
    pip install sdg-hub
    ```

-   Install the model training library:

    ```bash
    pip install training-hub
    ```

    Install the model training library with CUDA support:

    ```bash
    pip install training-hub[cuda]
    ```

    For additional options and details for installing the model training library, see the Training Hub installation guidelines.

-   Install the inference time scaling library:

    ```bash
    pip install its-hub
    ```


## Additional resources

-   [Training Hub installation guidelines](https://github.com/Red-Hat-AI-Innovation-Team/training_hub#installation)
