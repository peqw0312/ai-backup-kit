# Backup Manifest

Generated date: 2026-12-11. Platform: Muse. Account: main.

This manifest lists names, paths and sizes only. It holds no file contents and no credentials. Review it before sharing it or uploading it anywhere.

## 1. Memory and persona

- `~/MEMORY.md` — long term memory index — 18K
- `~/memory/` — daily memory files, 12 files — 480K
- `~/SOUL.md` — assistant persona and tone — 4K
- `~/IDENTITY.md` — assistant name and character — 4K
- `~/USER.md` — the user, what to call them and what they care about — 4K
- `~/AGENTS.md` — working conventions and lessons — 4K
- `~/PROACTIVE_PREFERENCES.md` — what to hear about unasked, and what never to raise — 4K

## 2. Skills

- `find-skills` — skills.sh — `~/.agents/skills/find-skills`
- `frontend-design` — skills.sh — `~/.agents/skills/frontend-design`
- `ai-backup-kit` — this repo — `~/workspace/custom-skills/ai-backup-kit`

Uninstalled, do not reinstall: `glassmorphism` — replaced by plain cards, no longer used.

## 3. Spaces and artifacts

- Reading list — `reading-list` — saved articles with notes
- Budget board — `budget-board` — monthly spending by category

Deleted: News board — `news-board` — 2026-12-10, replaced by the reading list.

## 4. Scheduled jobs

- Morning holdings read — weekdays 09:30 — read two broker apps and refresh the budget board
- Daily backup — daily 15:00 — pack the core files and upload a dated copy to the server

## 5. Important data

- `~/workspace/goals/` — goal workspaces with logs and records — 2.1M
- `~/workspace/qdii-server-site/` — core: deployment pack for the public data site — regenerable: built client and server output — 128K

## 6. Server side

- Trial server — 203.0.113.10 — 2027-01-09 — hosts the public data site and the backup folder

## 7. Avatar

- `~/workspace/avatars/avatar-main.webp` — light — 172K
- `~/workspace/avatars/avatar-main-darkmode.webp` — dark — 184K

## Never back up

Credentials, private keys, session files, passwords, tokens and payment details are never in this manifest and never in a pack. Dependency folders, build caches, audit screenshots, version snapshots and preview renders are left out because they can be regenerated. Anything that can be fetched online again is listed by name and source only, and its contents are not packed.

## Restore notes for another AI

- Memory and persona: read the files in section 1 to take over the context.
- Skills: reinstall each skill in section 2 from its source.
- Scheduled jobs: rebuild each job in section 4 from its schedule and purpose, since jobs cannot be imported.
- Spaces and artifacts: rebuild each item in section 3 from its slug and design, since hosted items cannot be imported.
- Data: copy the directories in section 5 and the server items in section 6.
