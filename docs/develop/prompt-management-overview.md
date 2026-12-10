---
$schema: urn:oasis:names:tc:dita:xsd:concept.xsd
---

# Reusable system instructions {#reusable-system-instructions}

Save effective system instructions as named prompts in MLflow to reuse them across playground sessions and share them with your team.

When you find system instructions that produce effective results in the playground, you can save them as a named prompt so that you and your team can reuse them across sessions. Saving a refined prompt creates a new version automatically, so you can track changes and return to earlier versions.

Saved prompts are stored in MLflow and scoped to your project by default. Any project member can browse and load prompts that others have saved, making it easier to standardize on instructions that work well for your use case.

If an administrator has configured a global prompt registry namespace, you can also browse and load prompts that your organization has curated. When you modify a global prompt, you can save a copy to your project namespace by using **Save As**.

Prompts can also contain template variables, written as `{{variable}}` placeholders, that are filled with specific values at runtime. You can use template variables in both loaded prompts and manually authored system instructions. When you or a team member loads a prompt that contains template variables, the playground displays an input panel where you enter values for each variable before running inference.

You can work with saved prompts from two locations:

Prompt tab in the playground
:   While testing a model, use the **Prompt** tab in the chatbot settings panel to save your current instructions, load prompts that you or your team have saved, or continue refining a prompt across sessions. The interface tracks your edits and shows an **Unsaved** indicator when your instructions differ from the last saved version.

Prompts page
:   To review and manage saved prompts outside of a playground session, use the **Prompts** page under **Gen AI studio**. This page provides a standalone view of all saved prompts in your project, and any prompts from the configured global namespace, through the MLflow prompt registry.
