#!/usr/bin/env bash
# Daily backup for the Muse adapter of ai-backup-kit.
# Builds the core pack from standard Muse paths, discovers spaces
# automatically, and uploads a dated copy when BACKUP_SERVER is set.
#
# Environment:
#   BACKUP_SERVER      user@host to upload to, empty means local pack only
#   BACKUP_DIR         remote folder, default /srv/backups
#   SSH_KEY            key for the upload, default ~/.ssh/id_ed25519
#   BACKUP_EXTRA_DIRS  space separated dirs under ~/workspace to include
#   BACKUP_AVATARS     space separated filenames under ~/workspace/avatars
#   BACKUP_EXCLUDES    file with one staging relative path per line to skip
#
# It never touches credentials. Public assets such as CDN libraries and
# CC0 models are left out by rule and recorded in the manifest instead.
set -euo pipefail

STAGE="$HOME/workspace/backup-pack-staging"
OUT="$HOME/workspace/your_files/muse-backup-latest.tar.gz"
DATE=$(date +%Y-%m-%d)

rm -rf "$STAGE"
mkdir -p "$STAGE/spaces" "$STAGE/avatars" "$HOME/workspace/your_files"

# Standard memory and persona files, copied when present.
for f in MEMORY.md SOUL.md IDENTITY.md USER.md AGENTS.md PROACTIVE_PREFERENCES.md TOOLS.md; do
  [ -f "$HOME/$f" ] && cp "$HOME/$f" "$STAGE"/
done
[ -f "$HOME/workspace/backup-inventory.md" ] && cp "$HOME/workspace/backup-inventory.md" "$STAGE"/

# Daily memory, minus the runtime derived bank.
if [ -d "$HOME/memory" ]; then
  cp -r "$HOME/memory" "$STAGE"/
  rm -rf "$STAGE/memory/bank"
fi

# Goal workspaces and extra data dirs named by the user.
[ -d "$HOME/workspace/goals" ] && cp -r "$HOME/workspace/goals" "$STAGE"/
for d in ${BACKUP_EXTRA_DIRS:-}; do
  [ -d "$HOME/workspace/$d" ] && cp -r "$HOME/workspace/$d" "$STAGE"/
done

# The skill itself, so the pack carries its own instructions.
[ -d "$HOME/workspace/custom-skills/ai-backup-kit" ] && cp -r "$HOME/workspace/custom-skills/ai-backup-kit" "$STAGE"/

# Avatar files named by the user.
for a in ${BACKUP_AVATARS:-}; do
  [ -f "$HOME/workspace/avatars/$a" ] && cp "$HOME/workspace/avatars/$a" "$STAGE/avatars"/
done

# Spaces, discovered automatically. Core source files only.
# Build outputs, dependencies, audit screenshots, version snapshots,
# preview renders, CDN libraries and public CC0 models stay out.
if [ -d "$HOME/workspace/ts-spaces" ]; then
  for space in "$HOME/workspace/ts-spaces"/*/; do
    slug=$(basename "$space")
    dest="$STAGE/spaces/$slug"
    mkdir -p "$dest"
    for f in index.html space.json icon.webp .xmds-icon AGENTS.md DATA-PLAN.md package.json bun.lock bunfig.toml tsconfig.base.json app.db; do
      [ -f "$space$f" ] && cp "$space$f" "$dest"/
    done
    for d in client server; do
      if [ -d "$space$d" ]; then
        mkdir -p "$dest/$d"
        (cd "$space$d" && tar cf - --exclude='./dist' --exclude='./dist-cvm' --exclude='./node_modules' . | tar xf - -C "$dest/$d")
      fi
    done
    [ -d "$space/drizzle" ] && cp -r "$space/drizzle" "$dest"/
    if [ -d "$space/assets" ]; then
      (cd "$space" && find assets -type f ! -name 'three.min.js' ! -path 'assets/models/*' -exec cp --parents {} "$dest"/ \;)
    fi
  done
fi

# User exclusions, one staging relative path per line.
if [ -n "${BACKUP_EXCLUDES:-}" ] && [ -f "$BACKUP_EXCLUDES" ]; then
  while IFS= read -r p; do
    case "$p" in ''|\#*) continue;; esac
    rm -rf "$STAGE/$p"
  done < "$BACKUP_EXCLUDES"
fi

(cd "$STAGE" && tar czf "$OUT" .)
rm -rf "$STAGE"
echo "local pack: $OUT ($(du -h "$OUT" | cut -f1), $(tar tzf "$OUT" | wc -l) files)"

if [ -n "${BACKUP_SERVER:-}" ]; then
  BACKUP_DIR="${BACKUP_DIR:-/srv/backups}"
  SSH_KEY="${SSH_KEY:-$HOME/.ssh/id_ed25519}"
  cat "$OUT" | ssh -o UserKnownHostsFile="$HOME/.ssh/known_hosts" -i "$SSH_KEY" "$BACKUP_SERVER" "mkdir -p '$BACKUP_DIR' && cat > '$BACKUP_DIR/muse-backup-${DATE}.tar.gz' && ls -la '$BACKUP_DIR/muse-backup-${DATE}.tar.gz'"
  echo "uploaded: $BACKUP_SERVER:$BACKUP_DIR/muse-backup-${DATE}.tar.gz"
else
  echo "no BACKUP_SERVER set, local pack only"
fi
