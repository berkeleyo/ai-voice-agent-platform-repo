# 🤖 AI Voice Agent Platform (Redacted)

![Redacted](https://img.shields.io/badge/Redacted-No%20secrets-success)
![Status](https://img.shields.io/badge/Status-Documentation--only-informational)

**Repository purpose:** document a **real-world AI Voice Agent platform** (architecture + operations) in a way that is safe to share publicly.

✅ **Redaction statement**
- No secrets (keys, tokens, credentials)  
- No tenant / organisation identifiers  
- No real IPs, hostnames, phone numbers, or UPNs (placeholders only, e.g. `example.com`, `203.0.113.0/24`)  
- No customer data or call recordings

---

## ✨ What this is

A production-minded, cloud-native **voice agent platform** that can:
- trigger outbound calls from an enquiry/event
- guide a caller through a structured question flow
- handle retries and confirmations
- persist structured answers
- send a concise outcome summary for follow-up
- support **safe rollout, validation, and rollback** paths

This repo is **documentation-first** and intentionally **code-light**.

---

## 🧩 System overview

### Core capabilities
- 📞 **Call orchestration** (start → answer → events)
- 🧠 **Question flow engine** (step-based prompts, validation, retry rules)
- 🗃️ **Answer persistence** (normalised fields + timestamps)
- ✉️ **Result summaries** (one-time email summary on completion)
- 🧰 **Operational controls** (config, smoke tests, rollback package pointer)

### Lifecycle
**Plan → Build → Test → Deploy → Operate → Improve**

---

## 🗺️ Architecture diagram (Mermaid)

```mermaid
flowchart LR
  U[User / Enquiry Source] -->|Trigger| API[HTTP Endpoint]
  API --> ORCH[Orchestrator Function]
  ORCH --> TEL[Telephony Provider]
  TEL -->|Webhook: Answer| VA[Voice Answer Function]
  TEL -->|Webhook: Events| VE[Voice Event Function]

  VA --> FLOW[Question Flow Engine]
  VE --> FLOW

  FLOW --> DB[(Data Store)]
  FLOW --> EMAIL[Email Sender]
  EMAIL --> AGENT[Operator Inbox]
  DB --> DASH[Reporting / Review]
```

---

## 📦 Repository layout

- `README.md` — high-level overview (this file)
- `RUNBOOK.md` — step-by-step operational guide (validation + rollback included)
- `docs/` — concise reference docs
- `scripts/` — realistic placeholder scripts + config examples
- `.gitignore` — clean cross-platform defaults

---

## 🏷️ Suggested GitHub metadata

### Repo description (short)
**Cloud-native AI voice agent platform — orchestration, structured Q&A, persistence, summaries, and operational runbooks (redacted).**

### Topics / tags
`azure` · `serverless` · `nodejs` · `functions` · `event-driven` · `telephony` · `voice` · `ai` · `cosmosdb` · `observability` · `runbook` · `security` · `architecture`

---

## 📌 Project description (paste your real summary here)

> **Replace this section** with your real project description (keep it redacted).  
> Include: the goal, the main flows, what “done” looked like, and what you learned.

---

## ✅ Quick-start (documentation repo)

This repo is ready to:
- unzip
- `git init`
- commit + push

No build step required unless you later add code.

---

## 🧭 Where to look next

- **Run operations:** `RUNBOOK.md`
- **Architecture details:** `docs/ARCHITECTURE.md`
- **Security posture:** `docs/SECURITY.md`
- **Cutover checklist:** `docs/CUTOVER_CHECKLIST.md`
- **Rollback plan:** `docs/ROLLBACK.md`
