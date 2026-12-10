---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Create an API key in the MaaS Portal {#generate-api-key-consumer-portal}

Create an API key to authenticate applications that send inference requests to models available to your account.

## Prerequisites

Your administrator must provide the portal URL and assign a subscription that grants access to a model.

## About this task

An API key authenticates an application to model endpoints. Treat the key as a credential. When API key federation is configured, a key created in the MaaS Portal can be used with models served by connected sites.

## Procedure

1.  Sign in to the MaaS Portal using the instructions from your administrator.

2.  Open **API keys**.

3.  Select the action to create an API key.

4.  Complete the fields shown in the form and submit it.

    If the form asks you to select a subscription, select one that provides access to the model that your application will use.

5.  Copy the key when the MaaS Portal displays it and store it in a secure location that your application can access.

    Do not include the key in source code, logs, or files that people without access should be able to read.


## Verification

Your application can use the API key with an endpoint for a model available to your account. Find the endpoint in **Model endpoints**.
