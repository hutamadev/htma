# 0009 — The legacy branch is permanent

- **Status:** Accepted
- **Date:** 2026-10-03
- **Deciders:** user (repo owner) + agent
- **Supersedes:** —

## Context

`origin/legacy` holds the owner's own legacy code from before the migration. A branch like this is usually the first candidate during branch cleanup, so it needs a written decision so it is not deleted on the grounds that "it is no longer used".

## Decision

- `origin/legacy` is a **permanent archive** owned by the owner.
- `git push origin --delete legacy` is forbidden, `git branch -D legacy` is forbidden, and force-pushing or overwriting its contents is forbidden.
- Reading and comparing (`diff`) against this branch for context remains allowed.
- For context: commit `289d216` (`docs: mark the legacy branch as a permanent user archive`) sits on the `feat/portfolio-update` working branch and is deliberately not opened as a PR at the owner's request.

## Consequences

- Branch cleanup must not touch `legacy`; every agent that is about to delete a branch must read this ADR first.
- No test or linter can enforce this rule — the only enforcement is reading this document and the operator's compliance.
- Deleting this branch cannot be undone through the repo; recovery is only possible from the owner's local clone.
- The `legacy` branch stays on the remote as long as the repo lives, so the branch list will never be fully "clean".
