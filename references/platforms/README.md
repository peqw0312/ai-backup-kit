# Platform adapters

Each platform gets one file in this folder, named `<platform>.md`. An adapter tells the skill where that platform keeps the portable state and how to list it.

## Adapter interface

Every adapter file must state these items, in this order:

- Status: implemented, planned or unverified.
- Memory and persona: the files that hold long term memory, persona, identity and preferences.
- Skills: where installed skills live and how to list them with source and location.
- Spaces and artifacts: how to list hosted pages, apps and documents.
- Scheduled jobs: how to list recurring and one time jobs.
- Important data: where project data and logs live.
- Exclusions: what that platform stores that must never be backed up.
- Restore notes: what transfers directly and what needs rebuilding on that platform.

## Rules for adapters

- Verify every path and command against the platform before writing it down.
- Mark anything unverified as planned, and never present a guessed path as verified.
- Keep the manifest format the same across platforms, so one manifest reads the same on any AI.
- A platform with no local file access gets a manifest only adapter: the manifest itself is the portable format, and the user pastes it into the new account.

## Implemented

- `muse.md` — Muse. Implemented and in use.

## Planned

- `claude-code.md` — Claude Code. Planned. Paths and commands are not verified yet, so verify them against Claude Code docs before writing the adapter.
- `chatgpt.md` — ChatGPT. Planned as a manifest only adapter. ChatGPT has no local skill system and no local file access, so no local inventory runs there. The manifest is still usable by pasting it into a chat.
- `glm.md` — GLM. Planned. Platform support for the skill format is not verified yet, so verify it before writing the adapter.
