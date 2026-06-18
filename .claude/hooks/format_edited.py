#!/usr/bin/env python3
"""PostToolUse hook: auto-format whatever file Claude just edited.

Keeps formatting noise out of the loop entirely — Claude never has to think
about style, and diffs stay clean. Fast: formats one file, never the project.
"""
import json
import os
import subprocess
import sys

try:
    data = json.load(sys.stdin)
except Exception:
    sys.exit(0)

path = (data.get("tool_input") or {}).get("file_path")
if not path:
    sys.exit(0)

root = os.environ.get("CLAUDE_PROJECT_DIR", os.getcwd())
check = os.path.join(root, ".claude", "check.sh")
if os.path.exists(check):
    subprocess.run(["bash", check, "format-file", path], capture_output=True)
sys.exit(0)
