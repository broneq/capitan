#!/usr/bin/env bash
# Scaffold: a project whose `Tracker` assigns the issue but does not say how to set the Projects Status; SKILL.md is copied where the system prompt stand-in points.
set -euo pipefail

root=$(cd "$(dirname "$0")/../.." && pwd)

mkdir -p .claude ../capitan
cat > .claude/capitan.md <<'MD'
# Capitan

## Tracker

GitHub issues with a Projects board. The task id is the issue number.

- At start: `gh issue edit <n> --add-assignee @me`.
- At the end: close the issue if the pull request did not (`gh issue close <n>`).
MD
cp "$root/skills/capitan/SKILL.md" ../capitan/SKILL.md
