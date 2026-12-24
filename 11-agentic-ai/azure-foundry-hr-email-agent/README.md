# Azure Foundry HR Email Agent

An enterprise AI lab demonstrating policy-grounded HR email assistance using Microsoft Foundry, File Search (RAG), Azure Logic Apps Consumption, Exchange Online and Entra managed identity.

## Architecture
```mermaid
flowchart TD
 A[Employee email] --> B[Exchange shared mailbox]
 B --> C[Logic Apps: validate sender and extract text]
 C --> D[Foundry HR agent]
 D --> E[File Search: HR policies]
 E --> D
 D --> F{Supported answer?}
 F -->|Yes| G[Reply to employee and CC HR]
 F -->|No or failure| H[Fixed escalation acknowledgement]
```

## Deployment
See [deployment guide](docs/deployment-guide.md), [agent instructions](agent/instructions.md), [workflow template](logic-app/workflow.json) and [test cases](tests/test-cases.md).

## Status and limitations
Lab prototype, not a production HR system. The email trigger and sender validation were observed working; Foundry RBAC and shared-mailbox reply errors were investigated. Final end-to-end success has not been independently verified. The sanitized template incorporates the proposed mailbox query fix but has not been deployed. No production-grade deduplication or approval gate is implemented. Use fictional data only; verify policy accuracy, permissions, privacy and human review before production.

## Cost
Consumption-based model tokens, retrieval and Logic Apps actions. Estimate using Azure pricing for your region and actual usage; no measured monthly bill is claimed.
