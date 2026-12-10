---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Access Feature Store data by using a single sign-on {#accessing-feature-store-data-by-using-single-sign-on}

You can access Feature Store from the OpenShift AI dashboard or a workbench without providing additional authentication. The system automatically passes your OpenID Connect \(OIDC\) token or service account token to the Feature Store API.

## Prerequisites

-   You have configured your cluster and Feature Store instance to use an external OIDC provider.
-   You have logged in to the OpenShift AI platform with your OIDC provider credentials.
-   Your OIDC token has the required claims, such as membership in the correct groups and namespaces, to pass the Feature Store role-based access control \(RBAC\) policies.

## Procedure

1.  Open the OpenShift AI dashboard or a workbench, such as a Jupyter notebook.

2.  Query Feature Store for training features.

    The system automatically passes your OIDC token or service account token to the Feature Store API.

    The following code example shows how to retrieve online features:

    ```python
    from feast import FeatureStore
    
    store = FeatureStore(repo_path="/path/to/feature_repo")
    features = store.get_online_features(
        features=["my_feature_view:feature1"],
        entity_rows=[{"entity_id": 1}]
    ).to_dict()
    print(features)
    ```


## Verification

-   Verify that the query returns the requested features.

!!! note
    If the query fails, check the following:

    -   An `Unauthorized (401)` response indicates that your token has expired or is invalid.
    -   A `Forbidden (403)` response indicates that your groups or namespaces do not have the required permissions.
