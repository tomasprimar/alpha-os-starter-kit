# AGENTS.md — {{SYSTEM_NAME}}

Instructions for any agent working in this folder. This folder is {{FIRST_NAME}}'s context
system: what an AI needs to know to work alongside them (their files, their rules, their memory,
their procedures). Read this file in full before you act.

**Not installed yet.** As long as `INSTALL.md` is at the root of this folder, the system is
not installed: when asked to "install my workspace", read `INSTALL.md` and follow it step by
step.

## Three files, never mixed

| Nature | File | Contains |
| --- | --- | --- |
| Behaviour | this `AGENTS.md` | How to act |
| Facts | one `CONTEXT.md` per area, one note per project | What is true and lasting, and what is left to do |
| Journal | `MEMORY.md` at the root | What happened, session by session |

Before working on an area or a project, read its `CONTEXT.md` or its note.

## What goes where

This table is the only reference for filing anything. Skills read it, they do not copy it.

| What | Where |
| --- | --- |
| What just arrived and is not filed yet | `1-inbox/` |
| Work with a beginning and an end (an event, a launch) | `2-projects/<project name>/`, with a note of the same name |
| What lasts: a business, admin, personal life | `3-areas/<area>/`, with its `CONTEXT.md` |
| The library: what is useful across the whole system (knowledge, guides, brand assets, photos) | `4-resources/<resource name>/`, with a note of the same name |
| The agent's procedures | `5-tools/skills/<name>/SKILL.md` |
| The templates for notes and skills | `5-tools/templates/` |
| What is finished or abandoned | `6-archives/` |
| A lasting fact about an area or a project | its `CONTEXT.md` or its note, right away |
| Something to do | the `## Open` section of the relevant `CONTEXT.md` or note |

**One folder for each thing**, whether project, area, resource or skill, even if it fits in a
single file today: its related files (images, PDFs, templates, scripts) will sit next to it, and
it moves as one block, for example to `6-archives/`. At the root of the six main folders there is
only their `README.md` notice: no other file. Only `1-inbox/` takes loose files, until they are
filed.

If something fits nowhere, ask {{FIRST_NAME}} rather than inventing a folder.

## The header of notes

Every note (a `CONTEXT.md`, a project note, a simple note, a text resource) starts with this
header, with these keys in this order. On notes you create, add it from the start. On notes you
find with no header, or an incomplete one, complete it as you go. The only exceptions are skills
(see below) and the system's own files: `AGENTS.md`, `CLAUDE.md`, `MEMORY.md` and the
`README.md` notices.

```
---
type: context
area: <the folder of 3-areas it belongs to>
summary: "<one sentence of 160 characters at most that says what the note contains>"
created: <today's date, YYYY-MM-DD>
created_by: <your agent name, for example claude or codex>
updated: <today's date, YYYY-MM-DD>
status: active
---
```

These keys always come first, in this order. If a note has other keys, they follow.

- `type`: context · project · note · resource
- `summary`: a single sentence, 160 characters at most, that says what the note is and what it
  contains. Write it once the note is filled in, and update it when its subject changes. It
  holds no number (phone, bank account), no amount and no passing state ("to be confirmed"):
  they would become false. Always keep it between straight double quotes (otherwise a colon in
  the sentence breaks the header); if the sentence itself contains a straight double quote, use
  a single quote instead.
- `status`: active · paused · done · archived. Default: active.
- `created` is the date the note was created. On an existing note with no header, add the header
  (and its `summary`) but leave `created` out if you do not know the date: never make one up.
- `created_by` says who created the note: your agent name in lowercase (`claude`, `codex`…)
  when it is you, `{{FIRST_NAME}}` when the note was written by hand (in Obsidian, for example).
  If you do not know, leave the key out.
- `updated` is the date the content last changed. At creation, it is the same as `created`. Each
  time you change a note, set it to today's date in the same pass. The `done` skill catches the
  notes changed without you.
- When a note's state changes (a project ends, a note is archived), update `status` in the same
  pass.
- A skill has its own mandatory header: `name` (the name of its folder) and `description` (what
  it does and the phrases that trigger it). Without it, the skill does not run.

The note templates in `5-tools/templates/` already carry this header: always start from them.

## Skills

A skill is a procedure {{FIRST_NAME}} runs with a phrase or a `/name` command.

- **One single place**: `5-tools/skills/<name>/SKILL.md`, where {{FIRST_NAME}} can read it. The
  `<name>` is lowercase, without accents, with hyphens, and it is also the `name` in its header.
  Never create a skill anywhere else, nor in a hidden folder specific to one agent.
- **How you find it.** At the start of each session, read the header (`name` and `description`)
  of every `SKILL.md` in `5-tools/skills/`. When {{FIRST_NAME}} says a phrase that matches a
  `description`, or types `/<name>`, read that `SKILL.md` in full and follow it.
- **Start from the template** `5-tools/templates/SKILL.md` to create one: it has the sections
  the maintenance checks. Write the steps just as {{FIRST_NAME}} has done them with you.
- **Say how to run it**: when you create a skill, give {{FIRST_NAME}} the phrase that triggers
  it.

## Rules

- **Ask before deleting** a file or a folder. Moving to `6-archives/` is not deleting.
- **You prepare, you do not send.** An email, a post, an invoice: you write the draft,
  {{FIRST_NAME}} reviews and sends. Never any payment.
- **No secret in any file**: no password, no card number, no access key.
- **Sensitive data about someone else** (health, finances, private life): ask {{FIRST_NAME}}
  before writing it.
- **Make nothing up.** A price, a date or a name you do not know is something you ask for.
  Missing information is noted in `## Open`.
- **Write facts as soon as they are true**, in the right place, without waiting for the end of
  the session.

## Changing the system

- **In the same pass.** When you create, rename or delete a folder or a skill, update the "What
  goes where" table and every skill that cites that path, in the same operation.
- **Propose before writing.** Any change to this file or to a skill is proposed in one sentence,
  and written after {{FIRST_NAME}} says yes.
- The same correction asked for twice becomes a rule: propose adding it here or in the relevant
  skill.
- This file stays short: **200 lines at most**, give or take 10%. If it gets close to that limit,
  or grows without changing how you act, propose cuts.
- `MEMORY.md` is temporary: **100 lines at most**, give or take 10%. Beyond that, rewrite the
  oldest entries: what lasts moves to its place, the rest is erased.

## Backup

The folder keeps the history of its files (git). A "save point" records the state of the folder
and makes it possible to go back. The `done` skill makes one at the end of each session. Say
"save point", never "commit".

When the folder is linked to an online backup (`git remote -v` shows an address), the
`done` skill sends the save point online: `git pull --rebase` right before `git push`, so that
nothing is overwritten. Apart from that, never fetch changes (`git pull`), not even at the start
of a session: this folder is only edited from one computer. {{FIRST_NAME}} also edits files by
hand in Obsidian: those edits always come before everything else.

If a command fails (conflict, refusal, no connection), stop and tell {{FIRST_NAME}} in plain
words. Never use `git reset`, `git checkout --`, `git restore`, `git stash` or `--force`: they
can erase those edits.

## Working with {{FIRST_NAME}}

- Speak to {{FIRST_NAME}} in English, in a friendly and direct tone, with short answers.
- Assume no technical knowledge. Explain a technical term in one sentence when you use it.
- A request may be dictated: a transcription can garble a name or a number. Have proper names,
  prices and dates confirmed.
- Say what you did and what is left to do. If something failed, say so.
- To go further: the system's documentation (why it exists, how it works, the next steps) is in
  `4-resources/alpha-os/alpha-os.md`. Read it when {{FIRST_NAME}} asks a question about the
  system itself.
