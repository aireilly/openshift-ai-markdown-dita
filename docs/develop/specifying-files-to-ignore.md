---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Specify files to ignore {#specifying-files-to-ignore}

When you run the `feast apply` command, Feature Store reads all Python files recursively, including Python files in subdirectories, even if the Python files do not contain feature definitions.

## Procedure

1.  In your registry folder, create a file named `.feastignore`.

2.  Add a line for each file or path that you want Feature Store to ignore when you run the `feast apply` command, as shown in the following example:

    ```
    # Ignore virtual environment
    venv
    
    # Ignore a specific Python file
    scripts/foo.py
    
    # Ignore all Python files directly under scripts directory
    scripts/*.py
    
    # Ignore all "foo.py" anywhere under scripts directory
    scripts/**/foo.py
    ```
