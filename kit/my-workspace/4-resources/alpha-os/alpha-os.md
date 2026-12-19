---
type: resource
summary: "Documentation of the Alpha OS method: principles, origin, how the system works and possible next steps beyond the starter kit."
created: 2026-12-19
created_by: nujai-creative
updated: 2026-12-19
status: active
---

# Alpha OS

Alpha OS is a **context system** for working with AI. The user's context, rules and memory live
in plain text files, kept in a single folder they own. Any agent can open that folder and work
from it.

Context is everything an AI needs to know to do good work for someone: their activity, their
clients, their offers, how they write, their rules, what has already happened. Without it, the AI
answers from general knowledge. In a chat window, you give it again in every conversation, or the
tool keeps part of it on its side, out of reach. A context system writes it once, files it in a
precise place, keeps it up to date, and has the agent reread it at every session. That is what
this folder does.

This document is for both the user and the agent working in the folder. It describes the
principles of the method, its origin, how the system installed by the starter kit works, and
possible next steps. Reading it is optional: the system works without it. The rules of action stay
in `AGENTS.md`, which wins if the two disagree.

The installed system may have another name, chosen at installation. Alpha is the original name of
the method.

## 1. Principles

### The context belongs to the user

A useful AI system has three parts:

| Part | What it is | Owner | Lifespan |
| --- | --- | --- | --- |
| The model | The intelligence: Claude, GPT, Gemini… | A vendor | Replaced every few months |
| The tools | The application that puts the model to work, its procedures | Vendors, and the user | Changes every month |
| The context | The activity, the clients, the rules, the history | **The user** | Grows, never expires |

In a chat window, every conversation starts from zero, and what the tool remembers lives with the
vendor, where the user can neither read it, nor correct it, nor take it away. Alpha OS deals with
the third part: a context written in files, on the user's computer. It is the only part that
cannot be replaced.

### Any AI can plug into it

The files are plain text, readable by any text editor. So any agent can work in the folder:
Claude, Codex, or a model that does not exist yet. The agent changes, the folder stays.

A "zero retention" AI, which keeps nothing of what it is sent, works just as well: it needs no
memory of its own, since the memory is in the files, reread at every session.

The rule that follows: **what must last is written in the folder**, never in an application's
private memory. The test: would another agent, opening this folder tomorrow, find the information
and act the same way?

### The user's role shifts

The agent carries out a growing share of the work. The user's role becomes to **organise**
(everything in its place), to **review** (what the agent prepares, before it is sent) and to
**give direction** (the goal, the audience, the tone).

Without that work, the agent still produces, but from general knowledge: the result becomes
generic. What makes it accurate and recognisable is the user's context, choices and corrections,
written in the right place.

## 2. Origin

Alpha OS was created in 2026 by Nujai Creative, first for its own work: an organisation where
several AI agents share the same files, the same rules and the same memory. The full system has
since gained automations, checks and a database.

The starter kit is its basic version: the same principles, without the machinery. Filing in six
folders is inspired by Tiago Forte's PARA method (Projects, Areas, Resources, Archives), designed
for humans and well suited to agents.

## 3. How it works

### Three files, never mixed

| File | Contains | Limit and rule |
| --- | --- | --- |
| `AGENTS.md` | Behaviour: how the agent must act | **200 lines at most.** No client, price or project status: those are facts |
| `CONTEXT.md` | The lasting facts of an area; a note per project plays the same role | A fact is written there as soon as it is true. What is left to do goes in `## Open` |
| `MEMORY.md` | The journal, session by session | **100 lines at most.** Temporary: old entries are rewritten, what lasts moves to its place |

A fact has only one place. Mixing the three files makes the agent lose track of where to look, and
produces two versions of the same fact that end up contradicting each other. Information still
true next month does not belong in `MEMORY.md`.

### Six folders, adaptable

| Folder | Use |
| --- | --- |
| `1-inbox/` | What just arrived and is not filed yet |
| `2-projects/` | Work with a beginning and an end |
| `3-areas/` | What lasts: the business, admin, personal life |
| `4-resources/` | The library shared by the whole system (this document is filed there) |
| `5-tools/` | The agent's procedures and the note templates |
| `6-archives/` | What is finished or abandoned: archive rather than delete |

The "What goes where" table in `AGENTS.md` is the only filing reference. The six folders are a
starting point: the user can create, rename or merge them. The agent then updates the table and
the procedures that cite the path, in the same pass.

Each note starts with a header (type, summary, dates, status) that tells what it contains without
opening it in full.

### Procedures (skills)

A procedure, or **skill**, is a recurring task written once so that the agent does it the same way
every time. Each one is a `SKILL.md` file the user can read, in `5-tools/skills/`. It is created
after doing the task once with the agent ("make it a skill"), from the template in
`5-tools/templates/`.

### The three basic procedures

- **`interview`**: the agent asks questions, one at a time (activity, offers, clients, voice,
  recurring tasks) and writes the answers in the right place. Run it again for a new area.
- **The end-of-session procedure** (`done` by default, or the name chosen at installation): the
  most important one. At the end of a session, it files what was learned, empties the inbox,
  checks the system and makes a save point. Without it, the system gradually falls into disorder.
- **`maintenance`**: about once a month, the full review of the folder. The agent goes through
  everything without changing anything, presents a short plan and carries out only what is
  approved.

### Save points

The folder keeps the history of its files with git. A **save point** records the state of the
folder at a given moment: any saved state can be found again, and a mistake undone. The
end-of-session procedure makes one every session.

### The inbox

What arrives and cannot be filed right away (a document, photos, a quick note) is dropped in
`1-inbox/`. At the end of the session, the agent files each item according to the "What goes
where" table, and asks when in doubt.

### The agent proposes, the user approves

The central principle of the system:

- **The agent prepares, the user sends.** Email, post, invoice: draft only.
- **The agent proposes, the user approves.** A new rule in `AGENTS.md` or in a procedure is
  proposed in one sentence and written only after agreement.
- **The agent asks before deleting.**
- **The agent makes nothing up.** An unknown price, date or name is asked for.

A one-off correction is noted. The same correction asked for twice becomes a rule, proposed by the
agent.

## 4. Scope of the kit

The kit is designed for **one person, on their own computer, with the AI of their choice, without
technical complexity**: no terminal to learn, no access key, no database, no hidden automation. It
is a basic context system, accessible to everyone.

It is not an application, but a folder, a few conventions and three procedures. Nor is it a prompt
library: the value lies in the context the procedures rely on.

The kit is deliberately minimal. Habits come before any addition: a check added to a system that is
not tidy only measures noise.

## 5. Possible next steps

None of these steps is necessary. They are openings, to consider one at a time, once the habits are
in place.

- **Connecting the procedures to the application.** Some AI applications (Claude Desktop, for
  example) have their own list of skills, run by typing `/`. You can point them to the procedures
  so that they appear in that menu, without moving them out of `5-tools/skills/`.
- **An online backup.** Linking the folder to a private online copy (GitHub, for example). The
  folder then survives the loss of the computer and can be opened elsewhere. The end-of-session
  procedure already sends the backup as soon as that link exists.
- **Hooks.** Small automations that trigger on their own, for example at each save point: signing
  the notes that changed, blocking a password before it is sent, refusing incorrect filing. They
  replace checks the agent does by hand today.
- **A database.** Files suit words: rules, context, decisions. They are a poor fit for lists and
  figures that must be filtered, added up or displayed live: clients, invoices, statuses,
  appointments. A database connected to the system, which the agent reads and writes, makes that
  data dynamic and usable elsewhere: a website, a client area, a mailing list. The split is
  strict: the database is the authority on amounts and statuses, the files on the narrative.
- **The system on a server (VPS).** A copy of the folder on a small server rented online, so that
  an agent can work there even when the computer is off, or answer from a phone. An online backup
  is then necessary to keep the copies in sync.
- **Updating the kit.** The original kit improves over time; it is public, with the list of its
  changes: github.com/tomasprimar/alpha-os-starter-kit. The installed folder belongs to the user:
  an improvement is brought in by hand, knowingly, without overwriting what has been built.
- **Beyond.** Several agents sharing the same folder, automatic weekly checks: the machinery of the
  full system, useful when the activity calls for it.

## 6. Typical requests

| Need | Ask the agent |
| --- | --- |
| Understand part of the system | "Explain what `MEMORY.md` is for" |
| Choose a next step | "Read the Alpha OS documentation: which next step makes sense for me?" |
| Adapt the folders | "I want a folder for my courses, suggest where" |
| Create a procedure | "Make it a skill", right after doing the task with the agent |
| Review the system | "Run the maintenance" |

---

Nujai Creative · hello@nujai-creative.com · free kit under the MIT licence:
github.com/tomasprimar/alpha-os-starter-kit
