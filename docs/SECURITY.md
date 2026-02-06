# SECURITY (Redacted)

## Principles
- **No secrets in code**: use a secret store (Key Vault / equivalent)
- **Least privilege**: operators can deploy/configure without reading secrets (preferred)
- **Idempotency**: webhook retries must be safe
- **Auditability**: correlation IDs in logs, minimal PII

## Telephony webhooks
- validate signatures (where supported)
- allowlist provider IP ranges where feasible (or use private ingress)
- enforce HTTPS

## Data handling
- store only what is required for follow-up
- avoid storing raw audio unless necessary (and document retention)
- apply retention policy to session records

## Logging
- never log:
  - tokens
  - phone numbers
  - raw transcripts (unless explicitly designed with redaction)
- prefer structured logs with:
  - correlationId
  - sessionId
  - step
  - outcome

## Placeholders
- Example ranges: `203.0.113.0/24`, `198.51.100.0/24`
- Example domain: `example.com`
