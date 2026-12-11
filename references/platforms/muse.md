# Muse adapter

Status: implemented.

## Memory and persona

- `~/MEMORY.md` — long term memory index.
- `~/memory/` — daily memory files, plus `memory/people/` and `memory/groups/`.
- `~/SOUL.md` — assistant persona and tone.
- `~/IDENTITY.md` — assistant name and character.
- `~/USER.md` — the user, what to call them and what they care about.
- `~/AGENTS.md` — working conventions and lessons.
- `~/PROACTIVE_PREFERENCES.md` — what the user wants to hear about unasked, and what never to raise.
- `~/TOOLS.md` — local tool notes.

## Skills

- `~/workspace/custom-skills/` — custom skills, SKILL.md only, plus `INDEX.md` with the full list.
- `~/.agents/skills/` — skills installed with their scripts and reference files.
- Keep the two locations separate in the manifest, and record the source of each skill.

## Spaces and artifacts

- List hosted web artifacts with `artifact.list`, and record slug and name for each.
- Local space files live under `~/workspace/ts-spaces/`, `~/workspace/space-versions/` and `~/workspace/space_data/`.
- Only source code and small data files are irreplaceable there. Dependency folders, audit screenshots, version snapshots and preview renders are regenerable, so leave them out of a pack.

## Avatar

- The active avatar image lives under `~/workspace/avatars/`, with light and dark variants and animated video variants.
- Pack the active avatar image and its dark variant, since they are small and unique.
- Video variants are optional in a pack, since the animated version can be generated again.
- Leave out old candidate options, frames and thumbnails, and say so in the manifest.

## Scheduled jobs

- List user jobs with `cron.list`, and leave out system jobs such as feed-pulse and heartbeat.
- Record name, schedule and purpose for each job, and mark one time jobs with their date.

## Important data

- `~/workspace/goals/` — goal workspaces with logs and records.
- Project data directories under `~/workspace/`, recorded per project with core and regenerable parts split.

## Server side

- Record any server the user runs things on, with address, what runs on it and expiry date.
- Never back up the server private key, and never write it into the manifest.

## Exclusions

- Never back up `~/.ssh/` private keys, session files, passwords, tokens or payment details.
- Never back up credentials stored in the Secure Vault, and never write them into the manifest.
- Anything available online again, such as installed skills and public packages, is listed by name and source only, and its contents are never packed.

## Restore notes

- Memory and persona files transfer directly by reading them.
- Skills reinstall from their recorded sources.
- Scheduled jobs and hosted spaces need rebuilding from the manifest, since neither can be imported.
- Measure sizes with `scripts/measure-muse.sh` before writing them into the manifest.

## Scheduled backups

- Run `scripts/backup-muse.sh` daily at the time the user chose, with `BACKUP_SERVER` set to the backup server address and `BACKUP_DIR` set to the remote folder.
- The script builds the core pack, saves a local latest copy under `~/workspace/your_files/`, and uploads a dated copy to the server.
- The script discovers spaces under `~/workspace/ts-spaces/` on its own, and copies only core source files. Build outputs, dependencies, audit screenshots, version snapshots, preview renders, CDN libraries and public CC0 models stay out by rule.
- Extra data dirs come from `BACKUP_EXTRA_DIRS`, a space separated list of dirs under `~/workspace/`. Avatar files come from `BACKUP_AVATARS`, a space separated list of filenames under `~/workspace/avatars/`. Extra skips come from `BACKUP_EXCLUDES`, a file with one staging relative path per line.
- The script pins the host key file with `UserKnownHostsFile=$HOME/.ssh/known_hosts`, because the shell runs as root and `/root/.ssh/` does not survive a VM replacement. Keep the server host key in the home directory file.
- Without `BACKUP_SERVER` the script builds the local pack only and skips the upload.
- When the backup server changes, update `BACKUP_SERVER` instead of editing the script.

## Measure

Run `bash ~/workspace/custom-skills/ai-backup-kit/scripts/measure-muse.sh`. It only reads sizes and prints them. It never writes, uploads or deletes anything.
