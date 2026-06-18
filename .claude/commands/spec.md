---
description: Write a short spec/plan before building something non-trivial
---

Before writing any code for: **$ARGUMENTS**

Produce a tight spec (no fluff). Think first, then write to `docs/specs/<slug>.md`:

1. **Goal** — one sentence. What does "done" look like for the user?
2. **Non-goals** — what we are explicitly NOT doing now.
3. **Approach** — the smallest design that fully solves it. Name the files you'll
   touch and the key functions/types. Call out any new dependency and justify it.
4. **Risks / unknowns** — what could go wrong, what you're unsure of.
5. **Verification** — exactly how you'll prove it works (command to run, test to add).

Keep it under a page. Then stop and let me confirm before you implement — unless
the task is obviously small, in which case note that and proceed.
