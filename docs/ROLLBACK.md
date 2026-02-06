# ROLLBACK (Redacted)

## Rollback strategy
This platform supports a **package-pointer rollback**:
- runtime references a versioned artifact (zip/package)
- rollback is a config change to point at the last known-good artifact

## Triggers
- webhook failures
- degraded call completion rate
- bad question flow content
- persistence schema mismatch

## Steps
1. Identify last known-good version (artifact URI or version tag)
2. Update runtime setting to point to it
3. Restart runtime
4. Run the smoke tests in `RUNBOOK.md`
5. Monitor telemetry

## Post-rollback
- capture incident notes
- open a follow-up PR to address root cause
- re-run deployment in lower environment first
