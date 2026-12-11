---
name: ai-backup-kit
description: Inventory an AI assistant's portable state into a manifest so it can be rebuilt on another account or AI.
---

# AI Backup Kit

## Inventory the portable state

- Ask the user which assistant and account the backup covers, then work from that platform adapter in `references/platforms/`.

- Collect memory and persona files first, since they hold the context no other system can rebuild.

- List installed skills with name, source and install location, and leave the skill contents out of the manifest.

- List hosted spaces and artifacts by slug and name, and record which ones hold user data worth rebuilding.

- List the assistant avatar image and its variants, since they are part of the assistant identity.

- List scheduled jobs with name, schedule and purpose, and mark one time jobs with their date.

- List important data directories with a short note on what each one holds.

- Record every project the same way, by path, size, irreplaceable core and regenerable bulk, and never write one project name into the method as the example.

- Measure every size with the platform script or `du`, and never guess a size.

## Classify before you write

- Put each item in one of three classes: manifest only, pack the contents, or never back up.

- Keep the manifest small by listing names, paths and sizes, and leave bulky contents out of it.

- Pack only irreplaceable contents such as memory files, persona files, small data logs and source code.

- Leave out anything the user can fetch online again, such as installed skills, public packages and hosted content, and record only its name and source in the manifest.

- Never back up credentials, private keys, session files, passwords, tokens or payment details, and never write them into the manifest or the skill.

- Leave out regenerable bulk such as dependency folders, build caches, audit screenshots, version snapshots and preview renders, and say so in the manifest.

## Write the manifest

- Copy `references/manifest-template.md` to the user's workspace and fill it in, keeping the section order.

- Write sizes, counts and dates from measured output, and leave a value blank when it cannot be measured.

- Write a restore note for each section that tells another AI how to take over from the manifest alone.

- Show the finished manifest to the user and ask them to review it before it is shared or uploaded anywhere.

## Pack the irreplaceable content

- Pack contents only when the user approves the pack, and confirm the exact scope before you start.

- Include the manifest in the pack, and exclude everything in the never back up class.

- Verify the pack by listing its contents and sizes, and report what went in and what stayed out.

## Schedule daily backups

- Set a daily job that runs the platform pack script at the time the user chose, and uploads the pack when a backup server is configured.

- Keep the pack script generic, and read the server address from the environment so no one server is written into the skill.

- Verify the upload by listing the remote file, and report a failure with the error instead of silently skipping it.

- Keep dated copies on the server, and overwrite only the local latest copy.

## Restore on another account or AI

- Tell the user that the manifest is plain Markdown, so any AI can read it after the user pastes it in.

- Explain that memory and persona files transfer directly, skills reinstall from their sources, and hosted spaces and scheduled jobs need rebuilding from the manifest.

- Explain that a new account starts with no shared state, so the user pastes the manifest or the pack into the new account themselves.

## Add a platform adapter

- Read `references/platforms/README.md` before adding a platform, and follow the adapter interface it defines.

- Implement one platform at a time, and verify every path and command against that platform before writing the adapter.

- Mark unverified platforms as planned, and never present a guessed path as verified.

## Available connectors

- Use `muse.connector_search` to find other connectors and `muse.skill_search` to find related skills.

- If nothing here fits, look on the web for a maintained API or MCP server and set it up with [Custom Connectors and MCPs](/opt/muse/skills/custom-connector-setup/SKILL.md), or build a custom connector.

## Alternatives for better results

- Re-run the inventory after a big change such as a new space, a new skill or a deleted board, and update the manifest in place.

- Keep the manifest beside the pack when a pack exists, so the two never drift apart.
