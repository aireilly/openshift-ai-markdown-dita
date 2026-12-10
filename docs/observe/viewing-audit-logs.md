---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# View audit records {#viewing-audit-records}

Cluster administrators can use OpenShift auditing to see changes made to the OpenShift AI Operator configuration by reviewing modifications to the DataScienceCluster \(DSC\) and DSCInitialization \(DSCI\) custom resources.

## Prerequisites

-   You have cluster administrator privileges for your OpenShift cluster.
-   You have installed the OpenShift CLI \(`oc`\) as described in the appropriate documentation for your cluster:
    -   [Installing the OpenShift CLI](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/cli_tools/openshift-cli-oc#installing-openshift-cli) for OpenShift Container Platform
    -   [Installing the OpenShift CLI](https://docs.redhat.com/en/documentation/red_hat_openshift_service_on_aws/4/html/cli_tools/openshift-cli-oc#installing-openshift-cli) for Red Hat OpenShift Service on AWS

## About this task

Audit logging is enabled by default in standard OpenShift cluster configurations. For more information, see [Viewing audit logs](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/security_and_compliance/audit-log-view#audit-log-view) in the OpenShift documentation.

!!! note
    In Red Hat OpenShift Service on AWS, audit logging is disabled by default because the Elasticsearch log store does not provide secure storage for audit logs. To configure log forwarding, see [Logging](https://docs.redhat.com/en/documentation/red_hat_openshift_service_on_aws/4/html/logging/index) in the Red Hat OpenShift Service on AWS documentation.

The following example shows how to use the OpenShift audit logs to see the history of changes made \(by users\) to the DSC and DSCI custom resources.

## Procedure

1.  In a terminal window, if you are not already logged in to your OpenShift cluster as a cluster administrator, log in to the OpenShift CLI as shown in the following example:

    ```
    $ oc login <openshift_cluster_url> -u <admin_username> -p <password>
    ```

2.  To access the full content of the changed custom resources, set the OpenShift audit log policy to `WriteRequestBodies` or a more comprehensive profile. For more information, see [Configuring the audit log policy](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/security_and_compliance/audit-log-policy-config#configuring-audit-policy_audit-log-policy-config).

3.  Fetch the audit log files that are available for the relevant control plane nodes. For example:

    ```
    oc adm node-logs --role=master --path=kube-apiserver/ \
      | awk '{ print $1 }' | sort -u \
      | while read node ; do
          oc adm node-logs $node --path=kube-apiserver/audit.log < /dev/null
        done \
      | grep opendatahub > /tmp/kube-apiserver-audit-opendatahub.log
    ```

4.  Search the files for the DSC and DSCI custom resources. For example:

    ```
    jq 'select((.objectRef.apiGroup == "dscinitialization.opendatahub.io"
                    or .objectRef.apiGroup == "datasciencecluster.opendatahub.io")
                  and .user.username != "system:serviceaccount:redhat-ods-operator:redhat-ods-operator-controller-manager"
                  and .verb != "get" and .verb != "watch" and .verb != "list")' < /tmp/kube-apiserver-audit-opendatahub.log
    ```


## Verification

-   The commands return relevant log entries.

!!! tip
    To configure the log retention time, see the [Logging](https://docs.redhat.com/en/documentation/openshift_container_platform/4.20/html/logging/index) section in the OpenShift documentation.
