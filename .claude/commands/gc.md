---
description: Garbage-collect recurring slop into a permanent, automated rule
---

Something keeps going wrong and I keep correcting it. Turn that class of problem
into a guardrail so it can never recur silently.

Context (what's been recurring): $ARGUMENTS

Do this:
1. **Name the class.** State the underlying pattern, not just the instance —
   e.g. "API handlers throw instead of returning a typed error."
2. **Pick the cheapest durable guard**, in this order of preference:
   - a **lint rule** (ESLint/ruff custom rule or config) that flags it on sight,
   - a **type** that makes the wrong thing unrepresentable,
   - a **test** that fails when it regresses,
   - failing those, a **one-line rule** appended to the `Conventions` section of `CLAUDE.md`.
3. **Implement it** and prove it fires (show it catching the bad case).
4. **Fix all existing instances** of the pattern in the codebase now.

The goal: I should never have to give this correction a third time.
