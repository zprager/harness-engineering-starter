---
description: Add a guardrail (lint rule / test / type / convention) to the harness
---

Add a guardrail for: **$ARGUMENTS**

A guardrail is anything that makes the codebase more legible or safer for future
agents *without* a human in the loop. Choose the most automated form that fits:

- **Lint/format config** — add or tighten a rule in the linter config.
- **Test** — add a test (or test scaffold) that locks in the desired behavior.
- **Type** — strengthen a type so the mistake won't compile.
- **Convention** — if it genuinely can't be automated, add a one-line rule to the
  `Conventions` section of `CLAUDE.md`.
- **Permission/hook** — if it's about autonomy, adjust `.claude/settings.json`.

Implement it, show it working, and explain in one line why this is the right level
of enforcement. Don't gold-plate — the smallest guard that holds is best.
