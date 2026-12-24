# Troubleshooting
| Symptom | Check |
|---|---|
| InvalidTemplate at domain condition | Use a quoted expression or escape literal @ as @@. |
| Compose secureData validation | Remove unsupported secureData settings. |
| Foundry 403 agents/write | Verify managed identity and Foundry RBAC data actions. |
| Outlook 404 ErrorInvalidMailboxItemId | Set Original Mailbox Address on both reply actions; verify generated connector code. |
| No response | Inspect trigger and run history, first failed action, mailbox delegation and response parsing. |
