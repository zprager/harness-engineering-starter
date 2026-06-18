---
description: Run the full verification gate and confirm the Definition of Done
---

Verify the current work is truly done. Do not declare success until every step passes.

1. Run the gate: `./.claude/check.sh verify` — fix everything it reports.
2. Run the tests if a test runner exists (npm test / pytest / dotnet test). Fix failures.
3. **Run the actual change** — start the app/command and exercise the new behavior.
   Describe what you observed, not what you expect.
4. Re-read your diff (`git diff`). Remove debug logs, dead code, and TODOs you
   introduced. Confirm it matches surrounding conventions.

Then report: what changed, how you verified it, and anything still open. If
anything failed and you couldn't fix it, say so plainly with the output.
