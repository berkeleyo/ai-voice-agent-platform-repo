# CUTOVER CHECKLIST (Redacted)

Use this when promoting a change from staging → production.

## 1) Change control
- [ ] Change record created
- [ ] Stakeholders notified
- [ ] Rollback owner assigned

## 2) Configuration freeze
- [ ] Confirm flow JSON reviewed and approved
- [ ] Confirm feature flags state (email, retry, max steps)
- [ ] Confirm webhook URLs correct (placeholders removed in real env)

## 3) Deploy
- [ ] Publish package/version
- [ ] Restart runtime (if required)
- [ ] Confirm runtime is healthy

## 4) Validate
- [ ] Health endpoint `200`
- [ ] Start endpoint `200`
- [ ] Answer webhook `200`
- [ ] Event webhook `200`
- [ ] End-to-end call completes successfully
- [ ] Summary delivered once

## 5) Monitor
- [ ] Error rate stable
- [ ] Latency within baseline
- [ ] No spike in webhook retries

## 6) Close-out
- [ ] Update documentation with version + findings
- [ ] File follow-up actions
