# Deployment
1. Create a shared mailbox and authorize the Outlook connection account with Full Access and Send As. Restrict inbound messages to authenticated internal senders.
2. Create a Foundry prompt agent with an economical supported model. Add approved sample HR files using File Search. Paste the agent instructions and test in Playground.
3. Create a Consumption Logic App with system-assigned identity. Assign the appropriate Foundry data-plane role at the narrowest supported scope. Create Outlook and Content Conversion connections in Designer.
4. Back up Code View. Replace placeholders in workflow.json (subscription, resource group, region, project, resource, agent name, example.com domain and addresses). Preserve actual connection IDs from Designer. Verify the Responses endpoint and request format against your agent's generated code. Paste the definition and parameters into Code View.
5. Verify both reply actions target the original shared mailbox. Save, send a fresh test message and inspect Runs history. Do not enable production auto-replies until reviewed.
6. Use only synthetic data. Secure run history where supported; implement deduplication, approval and restricted access before production.
