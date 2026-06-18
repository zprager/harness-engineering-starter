# starter-blaze-dev

A **harness-only** starter repo for building fast with Claude Code. It ships no app
code — it ships the *steering layer* that lets an agent run a task end-to-end and
arrive at a verified, clean state without you having to babysit it.

The premise (Harness Engineering): implementation is no longer the bottleneck.
Your leverage is the harness — the context, guardrails, and automation that make
the codebase legible to an agent and catch slop before it reaches you.

## What's in the box

```
CLAUDE.md                    # the constitution — read every session. Edit the PROJECT
                             #   block per project; keep the OPERATING RULES.
.claude/
  settings.json              # permission allowlist (fewer prompts) + the two hooks
  check.sh                   # stack-agnostic format / lint / typecheck (auto-detects)
  hooks/
    format_edited.py         # PostToolUse: auto-formats every file Claude edits
    verify_on_stop.py        # Stop: blocks "done" until lint+typecheck pass, loops errors back
  commands/
    spec.md   (/spec)        # plan before building
    done.md   (/done)        # run the full verification gate
    gc.md     (/gc)          # turn recurring slop into a permanent rule
    harden.md (/harden)      # add a guardrail
docs/
  DECISIONS.md               # terse decision log (context for future agents)
  specs/                     # /spec writes plans here
scripts/new-project.sh       # reset git + stamp a name when starting a real project
```

## The two mechanisms that kill "continue" prompts

1. **Auto-format on every edit.** You never spend a turn on style; diffs stay clean.
2. **A Stop-hook gate.** When Claude tries to finish, `check.sh verify` runs
   lint + typecheck. If it fails, the turn is *blocked* and the errors are handed
   back to Claude as context — so it fixes them itself instead of stopping and
   waiting for you to say "continue". (`stop_hook_active` prevents infinite loops.)

`check.sh` detects the toolchain from config files (package.json/tsconfig, ruff/mypy,
*.csproj, go, rust). Missing tools are skipped — it only fails on real errors, so it's
harmless in an empty repo and gets sharper as you add tooling.

## Use it

```bash
# start a new project from the starter
git clone <this-repo> my-app && cd my-app
./scripts/new-project.sh my-app
# open in Claude Code, then:
/spec build the thing
```

Edit the `PROJECT` block in `CLAUDE.md` once you pick a stack. As you learn the
project's hard-won lessons, append them to the `Conventions` section (or run `/gc`
to automate them). The harness gets smarter every time you do.
