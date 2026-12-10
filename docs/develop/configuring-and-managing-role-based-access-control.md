---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Configure and manage role-based access control {#configuring-and-managing-role-based-access-control}

You can set permissions using Role-Based Access Control \(RBAC\) to manage user access to Feature Store. This grants access to actions such as creating, reading, updating and deleting namespaces.

## Prerequisites

-   You have Administrator access.
-   You have created a Feature Store instance.

## Procedure

1.  Open your command line interface \(CLI\). Deploy the Feature store custom resource by running the following command:

    ```
    kubectl apply -f feature-store-cr.yaml
    ```

    1.  Locate the **Feature Store Custom Resource \(CR\) YAML file**, which is named feature-store-cr.yaml. You will see key value pairs. Change the key **type**: to Kubernetes:

        ```YAML
        apiVersion: feast.dev/v1
        kind: FeatureStore
        metadata:
          name: <feature-store-name>
          labels:
            feature-store-ui: enabled
        spec: # ... other configurations ...
        authz:
        type: Kubernetes
        ```

2.  Verify that your Feature Store projects were created.

    ```kubectl
    kubectl get feast
    
    <project name>
    kubectl get configmaps -l feast.dev/service-type=client
    
    <your-project-name> <feast project name> <number of data entries> <time since created>
    ```

3.  Configure data science project permissions. You must create a `permissions.py` file in the Feature Store pod terminal. This file must reside in the `feature_store directory.` You can use a role based policy, a group based policy, combined group namespace policy or read and write permissions.

    !!! note
        For an example of a `permission.py` file, see the [Feast Operator RBAC with TLS](https://github.com/feast-dev/feast/tree/master/examples/operator-rbac-openshift-tls).

4.  Transfer your local `permissions.py` file to the remote container filesystem. In a Kubernetes/OpenShift environment, you use a command-line tool such as oc OpenShift Command Line Interface or kubectl:

    ```
    `oc/kubectl cp <local-file> <remote-pod>:<remote-path>.`
    ```

5.  Configure and set up the Feature Store Server. If a cron job has been run previously, run feast apply on the online container. Open your command line interface \(CLI\) and run the following command:

    ```
    `oc create job --from=cronjob/feast-project-name cronjob-manual-$(date +%s) -n <project name>`
    
    `oc exec -it deployments/<feast deployment name> -c online -- feast apply`
    ```

6.  Configure authentication in the OpenShift web console. You have full control over your data science project access. You can grant and revoke access to users/groups instantly.

    1.  Log in to your OpenShift AI or OpenShift Console.

    2.  Navigate to the **Data Science Projects** tab and select the appropriate project.

    3.  Click **Permissions tab &gt; Users Groups.**

    4.  Name your group.

    5.  Under **Permissions**, choose a predefined role, add permissions, and click **Save**.

        !!! note
            The name of your group must exist in your identity provider. The identity provider is configured at the OpenShift cluster level, outside of the specific project you are working in.


## Verification

The deployment pod is running and you see the project details in the Feature Store UI and **Integration** tab.

<related-links>
&#10;    <link format="html" href="https://github.com/feast-dev/feast/blob/master/docs/reference/auth/kubernetes_auth_setup.md" scope="external">&#10;      <linktext>Setting up Kubernetes Authentication</linktext>&#10;    </link>&#10;    <link format="html" href="https://www.redhat.com/en/topics/containers/what-Kubernetes-role-based-access-control-rbac" scope="external">&#10;      <linktext>What is Kubernetes Role Based Access Control</linktext>&#10;    </link>&#10;  
</related-links>
