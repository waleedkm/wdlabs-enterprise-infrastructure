# Architecture

Proposed logical topology (not a verified inventory).

```mermaid
flowchart TD
 A[WD Labs] --> B[Azure]
 A --> C[Microsoft 365]
 A --> D[Hybrid infrastructure]
 B --> E[Foundry and Logic Apps]
 C --> F[Entra and Intune]
 D --> G[AD, Hyper-V and networking]
```
