# Backup Manifest

Generated date: <YYYY-MM-DD>. Platform: <platform>. Account: <optional label, never a password or secret>.

This manifest lists names, paths and sizes only. It holds no file contents and no credentials. Review it before sharing it or uploading it anywhere.

## 1. Memory and persona

- <file path> — <what it holds> — <size>

## 2. Skills

- <skill name> — <source> — <install location>

Uninstalled, do not reinstall: <skill name> — <reason>

## 3. Spaces and artifacts

- <name> — <slug> — <what it holds>

Deleted: <name> — <slug> — <date and reason>

## 4. Scheduled jobs

- <job name> — <schedule> — <purpose>

## 5. Important data

- <directory path> — <what it holds> — <size>
- <project directory> — core: <what is irreplaceable> — regenerable: <what can be rebuilt> — <size>

## 6. Server side

- <server label> — <address> — <expiry date> — <what runs on it>

## 7. Avatar

- <image path> — <light or dark> — <size>
- <video path> — <variant> — <size> — optional

## Never back up

Credentials, private keys, session files, passwords, tokens and payment details are never in this manifest and never in a pack. Dependency folders, build caches, audit screenshots, version snapshots and preview renders are left out because they can be regenerated. Anything that can be fetched online again is listed by name and source only, and its contents are not packed.

## Restore notes for another AI

- Memory and persona: read the files in section 1 to take over the context.
- Skills: reinstall each skill in section 2 from its source.
- Scheduled jobs: rebuild each job in section 4 from its schedule and purpose, since jobs cannot be imported.
- Spaces and artifacts: rebuild each item in section 3 from its slug and design, since hosted items cannot be imported.
- Data: copy the directories in section 5 and the server items in section 6.
