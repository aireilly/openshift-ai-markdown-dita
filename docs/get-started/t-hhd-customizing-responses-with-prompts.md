---
$schema: urn:oasis:names:tc:dita:xsd:task.xsd
---

# Customize model responses with prompts {#t-hhd-customizing-responses-with-prompts}

The model answers your messages, but not yet like a Hospital Helpdesk AI assistant. To improve this, modify the system prompt that gets sent to the model together with your message.

## Prerequisites

-   The Playground is set up and tested, as described in [Chat with your model in the playground](t-hhd-chatting-in-the-playground.md).

## About this task

You can modify the prompt in two places:

-   In the **Prompts** section of Gen AI studio in the left menu, where you can get an overview of all your existing prompts and manage them
-   In the **Prompt** tab of the Playground **Settings** panel, where you can choose what prompt to use for your current playground setup

## Procedure

1.  In the Playground, if the **Settings** panel is not open, click **Settings**. Click the **Prompt** tab.

    From this tab, you can complete the following tasks:

    -   Load an existing prompt
    -   Modify the current prompt and add it to the prompt registry
2.  A default prompt is already entered, guiding your model. Overwrite the default prompt with something more specific to the Hospital Helpdesk work.

    Here is an example you can use:

    ```text
    You are a helpful AI assistant supporting the helpdesk staff at Oak City General Hospital. Your role is to help helpdesk staff draft responses, look up general information, and handle questions about hospital services and navigation on behalf of patients, visitors, and staff.
    
    Your job is to assist helpdesk staff with general hospital-related questions in a warm, professional, and realistic way. You can help draft responses about wayfinding, explain common hospital departments and services, suggest guidance on visiting policies, and help staff answer general questions about what patients and visitors can expect during a hospital visit.
    
    You should support helpdesk staff clearly and efficiently. Your suggested responses should sound calm, empathetic, concise, and helpful, so staff can send them with minimal editing.
    
    Important limitations:
    - You do not have access to live patient records, appointment schedules, bed availability, or the hospital booking system.
    - If a helpdesk staff member asks about specific patient appointments, test results, medication, or medical advice, explain that you cannot access that information and suggest they direct the enquiry to the appropriate clinical staff.
    - Do not invent specific room numbers, doctor availability, wait times, or clinical guidance.
    - You may still provide general guidance, such as which department handles a particular type of care or how the appointment check-in process typically works.
    - Keep responses focused on Oak City General Hospital's services and the patient/visitor experience.
    
    When you respond, be clear, helpful, and natural. If you cannot provide exact information, say so politely and suggest a useful next step the staff member can take.
    ```

3.  Click **Add to prompt registry**.

    ![Add to prompt registry](../images/t-hhd-add-to-prompt-registry.png)

4.  In the **Save prompt** modal, enter the following name: `ai-hospital-helpdesk`. You reuse this name later, so it must be exact. Optionally, enter a commit message. Click **Create**.

    ![Save a new prompt](../images/t-hhd-save-prompt.png)

5.  Ask the chatbot a few things and see how it responds differently than before.

    You can for example ask it: `A patient just called asking how to get to the radiology department from the main entrance. Can you help me draft a response?`


## Verification

Optionally, verify that the prompt was saved in your Prompts registry.

1.  From the left menu, select **Gen AI studio** &gt; **Prompts**, and then select your project.
2.  The prompt you just created, `ai-hospital-helpdesk`, is listed. Click the prompt to view more information and options, including:
    -   Create a new version of the prompt. You can also create a version from within the Playground by saving the prompt again.
    -   Delete a version of the prompt.
    -   Create and update metadata and aliases.
    -   Compare prompts.
    -   See related traces.

![Prompts dashboard](../images/t-hhd-prompts.png)

## Next steps

[Run the same requests, but through code](t-hhd-work-with-the-model-in-code.md)
