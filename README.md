# Alpha OS — starter kit

**English** · [Français](README.fr.md)

**A context system for working with AI: your context lives in your own files, and any agent can
read it.**

Everything an AI needs to know to work well with you (your activity, your clients, your rules,
what has already happened) is written in a folder on your computer, in plain text files. The agent
rereads that folder at every session, so the conversation no longer starts from zero. Change
agents, and the folder stays.

This kit is the basic version, made for beginners: an empty folder in six parts, and an installer
the agent follows by itself. No terminal to learn, no access key, no database. It comes in English
and in French.

## What you need

- A computer: Mac, Windows, Linux or Chromebook.
- An AI agent that works in your files: Claude (desktop app, Code tab, or Claude Code), Codex
  (ChatGPT app or command line), or any agent that reads `AGENTS.md`.
- Optional: [Obsidian](https://obsidian.md), to read and edit your files comfortably, and git, for
  save points (the agent explains how to install it if it is missing).

## Install

1. **Download** [alpha-os-starter-kit-en.zip](https://github.com/tomasprimar/alpha-os-starter-kit/releases/latest/download/alpha-os-starter-kit-en.zip),
   then unzip it: a `my-workspace` folder appears.
2. **Rename it** to the name you want for your system (or let the agent suggest "Alpha").
3. **Put it** in your home folder. On a Mac, **not** in iCloud Drive, nor in Desktop or Documents
   if iCloud syncs them. On a Chromebook, in "Linux files".
4. **Open your agent on that folder** and tell it: "install my workspace".
5. Answer its questions, one at a time: your first name, your activity, the name of your system,
   then a few questions about what you do. You can skip any of them.
6. Then open the same folder in Obsidian: "Open folder as vault".

If the installation is interrupted, say "install my workspace" again: the agent resumes where it
stopped.

## Day to day

| When | What you tell the agent |
| --- | --- |
| Every session | Open the agent in this folder |
| To teach it your activity | "start the interview" |
| At the end of each session | "let's wrap up" |
| After doing a task once with it | "make it a skill" |
| About once a month | "run the maintenance" |

Drop anything you have no time to file in `1-inbox/`: the end of the session takes care of it.

## What is in the folder

```
my-workspace/
├── AGENTS.md          the agent's rules, and the "What goes where" table
├── CLAUDE.md          one line that points to AGENTS.md
├── MEMORY.md          the session journal
├── INSTALL.md         the installer, archived once the installation is done
├── 1-inbox/           what just arrived, not filed yet
├── 2-projects/        what has a beginning and an end
├── 3-areas/           what lasts: your business, your admin, your personal life
├── 4-resources/       your library, including the system's documentation (alpha-os/)
├── 5-tools/           the agent's procedures (skills) and the note templates
└── 6-archives/        what is finished or abandoned
```

The system rests on three ideas:

- **Three files, never mixed**: `AGENTS.md` says how to act, one `CONTEXT.md` per area says what is
  true, `MEMORY.md` tells what happened.
- **Written procedures** (*skills*): a recurring task, described once, that the agent does the same
  way every time. Three are included: `interview`, `done` (the end-of-session tidy-up, which you
  can rename) and `maintenance`.
- **The agent proposes, you approve**: it prepares, you send; it asks before deleting; it makes up
  no price, date or name; no password goes in the files.

For the why, the how and the possible next steps, read
[`4-resources/alpha-os/alpha-os.md`](kit/my-workspace/4-resources/alpha-os/alpha-os.md), or simply
ask your agent.

## Your folder is yours

Once installed, your system belongs to you: change it as you like. When a new version of the kit
comes out, nothing changes on your side automatically; read the [changelog](CHANGELOG.md) and bring
in by hand what interests you (your agent can do it with you).

The kit holds no shortcut, no folder specific to one agent and no step reserved for one operating
system: the same folder is meant to work everywhere. Windows and Chromebook have not been tested on
a real device yet: your feedback is welcome.

## Contributing

An idea, a problem, an installation that went wrong: open an
[issue](https://github.com/tomasprimar/alpha-os-starter-kit/issues), in English or French. To
propose a change, read [CONTRIBUTING.md](CONTRIBUTING.md).

## Licence

[MIT](LICENSE): you may use, copy, modify, share and even sell this kit, on one condition: keep the
copyright notice and the licence in the copies.

Created by Thomas Primard, [Nujai Creative](https://nujai-creative.com).
