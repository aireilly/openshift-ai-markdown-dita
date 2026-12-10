---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Chat with your model in the playground {#t-hhd-chatting-in-the-playground}

Now that you have a model deployed, use it to verify that it works.

## About this task

In OpenShift AI you can use the **Playground** to send messages to the model. Use it to confirm the model works and to see how it responds to different messages.

## Procedure

1.  Navigate to **Gen AI studio** &gt; **Playground** in OpenShift AI. Ensure that you select your project.

2.  Create the playground:

    1.  Click **Create Playground**.

    2.  Select your deployed model.

    3.  Click **Create**.

        ![Create Playground](../images/t-hhd-create-playground.png)

3.  After a couple of minutes, the playground is ready to use.


## Verification

Send a message to the model, such as Hi, and see how it responds. If the playground is set up correctly, the model replies.

![Playground Response](../images/t-hhd-playground-response.png)

If the model takes too long to respond and the request times out, increase the timeout limits as described in the following section.

**Increase the timeout limits when running on CPU**

Responses can take longer than the default 30-second timeout allows. There are two timeouts in the stack that both need to be increased. You can do this in two ways:

**Option 1, OpenShift CLI \(web terminal or local\):**

```terminal
oc apply -n <your-project-name> -f https://raw.githubusercontent.com/rh-aiservices-bu/hospital-helpdesk/main/setup/increase-timeouts-job.yaml
```

!!! note
    This command uses the `demo-setup` service account that the script in [Install local object storage with a script](t-hhd-running-a-script-to-install-storage.md) creates. If you created your connections manually, use Option 2.

**Option 2, OpenShift console \(Import YAML\):**

In the OpenShift console, click **\+** in the navigation bar, click **Import YAML**, select your project, and paste the following code:

```yaml
---
apiVersion: v1
kind: ServiceAccount
metadata:
  name: demo-setup
---
apiVersion: rbac.authorization.k8s.io/v1
kind: RoleBinding
metadata:
  name: demo-setup-edit
roleRef:
  apiGroup: rbac.authorization.k8s.io
  kind: ClusterRole
  name: edit
subjects:
  - kind: ServiceAccount
    name: demo-setup
---
apiVersion: batch/v1
kind: Job
metadata:
  name: increase-timeouts-through-oc
spec:
  selector: {}
  template:
    spec:
      containers:
        - args:
            - -ec
            - |-
              echo -n 'Increasing timeouts'
              oc apply -f https://github.com/rh-aiservices-bu/hospital-helpdesk/raw/main/setup/increase-timeouts-job.yaml
          command:
            - /bin/bash
          image: image-registry.openshift-image-registry.svc:5000/openshift/tools:latest
          imagePullPolicy: IfNotPresent
          name: increase-timeouts-through-oc
      restartPolicy: Never
      serviceAccount: demo-setup
      serviceAccountName: demo-setup
```

After the job completes, the response timeout increases to 10 minutes.

## Next steps

[Customize model responses with prompts](t-hhd-customizing-responses-with-prompts.md)
