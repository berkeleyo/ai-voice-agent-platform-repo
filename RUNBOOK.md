# RUNBOOK — AI Voice Agent Platform (Redacted)

> Operational guide for a serverless voice agent platform.  
> All identifiers are placeholders (e.g. `example.com`, `203.0.113.0/24`).

---

## 1) Scope & operating assumptions

### Scope
- voice orchestration endpoints (start/answer/events)
- question flow configuration
- persistence layer
- email summary delivery
- validation + rollback approach

### Not in scope
- billing, customer support workflows, or CRM integrations
- sensitive logging or recording storage

---

## 2) Pre-flight checks

### Access
- CLI authenticated to the correct subscription/account
- least-privilege role for deployments
- secret store access is **read-only** for operators (preferred)

### Configuration sanity
- `scripts/config/voice-flow.example.json` reviewed and committed
- email sender domain verified (or disabled in non-prod)
- placeholder webhooks configured at telephony provider

---

## 3) Deploy (package-based)

> This runbook assumes a **package deployment** model where the runtime points to a versioned artifact.

### A) Build a deployment package
- Ensure the repo (or the deployment source) is in a clean state
- Create a zip package that includes the app content (or function bundle)

Use one of:
- `scripts/deploy/package_and_publish.ps1` (PowerShell)
- `scripts/deploy/package_and_publish.sh` (bash/macOS)

### B) Publish package reference
- Update the runtime setting to point to the new package URI
- Restart the service/runtime (if applicable)

---

## 4) Validation (must-pass)

### Smoke tests (HTTP)
Run:
- health/status endpoint
- “start call” endpoint (dry-run if supported)
- “answer” webhook endpoint
- “event” webhook endpoint

Example (placeholder):
- `GET https://example.com/api/health`
- `POST https://example.com/api/call/start`

### Functional validation (call flow)
- Confirm:
  - call is placed successfully (or simulated)
  - prompts progress through expected steps
  - answers are persisted
  - email summary sends once (and only once)

### Observability checks
- verify logs for:
  - correlation IDs
  - error rates
  - retries / timeouts
- confirm no secrets are emitted into logs

---

## 5) Operate

### Routine checks
- error rate trend
- webhook failures / signature issues
- datastore write latency
- email send failure rate

### Common operational actions
- update question list / phrasing (config-driven)
- disable email summaries (feature flag)
- reduce max items per summary payload (if integrating with chat platforms later)

---

## 6) Rollback

### When to rollback
- voice flow regressions
- webhook handler failures
- unexpected latency or timeout increase
- incorrect persistence / data shape changes

### Rollback procedure (package pointer)
1. Identify last known-good package URI/version
2. Update runtime package reference to the known-good version
3. Restart runtime
4. Re-run validation smoke tests
5. Monitor for 15–30 minutes (errors/latency)

**Rollback validation**
- webhook endpoints return `200`
- call flow reaches completion
- no duplicate summary sends

---

## 7) Incident notes template

- **Start time (UTC):**
- **Impact:**
- **Symptoms:**
- **Last change:**
- **Mitigation:**
- **Root cause:**
- **Corrective actions:**
