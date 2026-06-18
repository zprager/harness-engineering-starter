# Decision Log

A running log of architectural decisions. One entry per decision. Keep it terse —
this is context for future agents (and you), not a formal document.

Format:
```
## <date> — <short title>
**Decision:** what we chose.
**Why:** the reasoning / what we traded off.
**Alternatives rejected:** brief.
```

---

## 2026-06-18 — Adopt harness-only starter
**Decision:** This repo is a stack-agnostic agent harness, not an app skeleton.
**Why:** Implementation is cheap; the bottleneck is steering. The reusable value
is the context layer (CLAUDE.md), the format/lint/typecheck gate, and the commands.
**Alternatives rejected:** bundling a Next.js skeleton — would couple the starter
to one stack and rot faster than the harness layer.
