#!/usr/bin/env bash
# Read-only size report for the Muse adapter of ai-backup-kit.
# Usage: bash ~/workspace/custom-skills/ai-backup-kit/scripts/measure-muse.sh
# It only reads sizes. It never writes, uploads or deletes anything.

report() {
  local path="$1"
  local label="$2"
  if [ -e "$path" ]; then
    du -sh "$path" | awk -v l="$label" '{print l": "$1" "$2}'
  else
    echo "$label: missing"
  fi
}

report "$HOME/MEMORY.md" "memory-index"
report "$HOME/memory" "memory-dir"
report "$HOME/SOUL.md" "soul"
report "$HOME/IDENTITY.md" "identity"
report "$HOME/USER.md" "user"
report "$HOME/AGENTS.md" "agents"
report "$HOME/PROACTIVE_PREFERENCES.md" "proactive-preferences"
report "$HOME/TOOLS.md" "tools"
report "$HOME/workspace/custom-skills" "custom-skills"
report "$HOME/.agents/skills" "agent-skills"
report "$HOME/workspace/goals" "goals"
report "$HOME/workspace/avatars" "avatars-dir"

echo "memory-files: $(find "$HOME/memory" -type f 2>/dev/null | wc -l)"
echo "avatar-images: $(find "$HOME/workspace/avatars" -maxdepth 1 -name "*.webp" 2>/dev/null | wc -l)"
echo "custom-skills-count: $(find "$HOME/workspace/custom-skills" -mindepth 1 -maxdepth 1 -type d 2>/dev/null | wc -l)"
echo "agent-skills-count: $(find "$HOME/.agents/skills" -mindepth 1 -maxdepth 1 -type d 2>/dev/null | wc -l)"
