# ARCHITECTURE (Redacted)

## Logical components
- **API ingress**: HTTP endpoints for call start and webhooks
- **Orchestrator**: creates call sessions and correlation IDs
- **Voice handlers**:
  - `voice-answer` — returns an NCCO/IVR-style response (or equivalent)
  - `voice-event` — captures user input / DTMF / speech events
- **Flow engine**: step machine (question index → prompt → validate → next)
- **Persistence**: stores session state and answers
- **Notification**: sends summary on completion (exactly-once)

## Data model (high level)
A single session document typically includes:
- session ID, correlation ID
- created/updated timestamps
- current step index
- answers map
- `emailedAt` (for idempotency)

## Non-functional considerations
- Idempotency for webhook retries
- Timeouts and replay protection
- Observability with correlation IDs
- Feature flags for risky changes (email on/off, retries, max steps)

## Mermaid (sequence)

```mermaid
sequenceDiagram
  participant Source as Enquiry Source
  participant API as Start Endpoint
  participant Tel as Telephony Provider
  participant VA as Voice Answer
  participant VE as Voice Event
  participant DB as Data Store
  participant Mail as Email Sender

  Source->>API: Trigger outbound call
  API->>DB: Create session + correlation ID
  API->>Tel: Initiate call (webhook URLs)
  Tel->>VA: answer webhook
  VA->>DB: Read session + step
  VA-->>Tel: Return prompt (question N)
  Tel->>VE: event webhook (user response)
  VE->>DB: Persist answer + advance step
  VE-->>Tel: Continue / next prompt

  VE->>Mail: Send summary (once)
  Mail-->>Source: Delivered to operator inbox
```
