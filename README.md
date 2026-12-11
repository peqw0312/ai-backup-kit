# AI Backup Kit

Inventory an AI assistant's portable state into a manifest, so it can be rebuilt on another account or AI.

## What it does

- Lists memory and persona files, installed skills, hosted spaces, scheduled jobs, important data, servers and avatar images in one manifest.
- Packs only the irreplaceable contents, and leaves out everything that can be fetched online again.
- Never backs up credentials, private keys, session files, passwords, tokens or payment details.
- Schedules a daily pack and upload when a backup server is configured.
- Ships a restore note with every section, so another AI can take over from the manifest alone.

## Quick start

1. Install the skill, then ask your assistant to inventory your setup.
2. Review the manifest it writes, and correct anything it got wrong.
3. Approve the pack, and keep the manifest beside the pack so the two never drift apart.

## Install

### Muse

Copy this folder to `~/workspace/custom-skills/ai-backup-kit/`, then use it in any chat. Verified on Muse.

### Claude Code

Copy this folder to `~/.claude/skills/ai-backup-kit/`. The adapter in `references/platforms/` is planned, and its paths are not verified yet.

### ChatGPT and GLM

These platforms do not run local pack scripts. Use the manifest only: ask your assistant to fill in `references/manifest-template.md`, then paste the finished manifest into the new account. Adapters are planned, and their paths are not verified yet.

## How it works

1. **Inventory.** Collect memory and persona first, then skills, spaces, jobs, data, servers and avatar.
2. **Classify.** Every item is manifest only, pack the contents, or never back up.
3. **Write the manifest.** Copy `references/manifest-template.md`, fill it in with measured sizes, and show it to the user for review.
4. **Pack.** Pack the irreplaceable contents only after the user approves, and verify the pack by listing it.
5. **Schedule.** Run the platform pack script daily, and upload a dated copy when a server is configured.
6. **Restore.** Paste the manifest or the pack into the new account, and follow the restore notes.

See `examples/manifest-example.md` for a filled example, and `SKILL.md` for the full method.

## What goes in, and what never does

In the pack: memory files, persona files, small data logs, source code, the manifest itself.

Listed by name and source only: installed skills, public packages, CDN libraries, public CC0 models.

Never in the manifest and never in a pack: credentials, private keys, session files, passwords, tokens, payment details.

Left out because they can be regenerated: dependency folders, build outputs, build caches, audit screenshots, version snapshots, preview renders.

## Daily backups

`scripts/backup-muse.sh` builds the core pack, saves a local latest copy, and uploads a dated copy when `BACKUP_SERVER` is set. See `references/platforms/muse.md` for the environment variables.

## Limitations

- A new account starts with no shared state. The user pastes the manifest or the pack into the new account themselves.
- Hosted spaces and scheduled jobs cannot be imported. They are rebuilt from the manifest.
- Only the Muse adapter is implemented and verified. Other adapters are planned.

## License

MIT. See `LICENSE`.
