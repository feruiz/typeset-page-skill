#!/usr/bin/env bash
# Copies the skill from the live site, so this repo never drifts from typeset.page.
set -euo pipefail
cd "$(dirname "$0")"
curl -fsS https://typeset.page/.well-known/agent-skills/typeset-page/SKILL.md -o skills/typeset-page/SKILL.md
sha256sum skills/typeset-page/SKILL.md
