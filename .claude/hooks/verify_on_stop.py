#!/usr/bin/env python3
"""Stop hook: the gate that removes the "continue" prompt.

When Claude tries to end its turn, run the full lint + typecheck gate. If it
fails, block the stop and hand the errors back to Claude as context so it keeps
working until the code is actually clean — instead of the human having to notice
and re-prompt.

`stop_hook_active` guards against infinite loops: if we already blocked once and
Claude is still going, we don't re-block on the same pass.
"""
import json
import os
import subprocess
import sys

try:
    data = json.load(sys.stdin)
except Exception:
    sys.exit(0)

# Avoid loops: if this stop was already triggered by us, let it through.
if data.get("stop_hook_active"):
    sys.exit(0)

root = os.environ.get("CLAUDE_PROJECT_DIR", os.getcwd())
check = os.path.join(root, ".claude", "check.sh")
if not os.path.exists(check):
    sys.exit(0)

result = subprocess.run(["bash", check, "verify"], capture_output=True, text=True)
if result.returncode != 0:
    reason = (result.stdout + "\n" + result.stderr).strip()[:6000]
    print(json.dumps({
        "decision": "block",
        "reason": (
            "The verification gate failed (format/lint/typecheck). Fix every "
            "error below, then continue — do not stop until the gate passes:\n\n"
            + reason
        ),
    }))
sys.exit(0)
