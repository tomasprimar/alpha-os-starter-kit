# Contributing

Thank you for wanting to improve the kit. It is made for beginners, and every change is judged by
that. Issues and pull requests are welcome in English or French.

## Report a problem or suggest an idea

Open an [issue](https://github.com/tomasprimar/alpha-os-starter-kit/issues). For an installation
problem, give your computer (Mac, Windows, Linux, Chromebook), your agent (Claude, Codex…) and what
the agent did or said. Never paste personal information from your own workspace.

## Propose a change

1. Fork the repository and create a branch.
2. Change what is in `kit/`: `my-workspace/` (English) and `mon-workspace/` (French) are exactly
   what people receive. **The two must stay in step.** If you only speak one of the languages,
   change that one and say so: the other will be done for you.
3. Run `./scripts/verify.sh`: it must end with no failure (« ÉCHEC »).
4. **Test with a real installation**: copy the workspace folder to an empty place, open an agent on
   it, say "install my workspace" and go through to the end. In your pull request, say which agent
   and which computer you tested with.
5. Add a line to `CHANGELOG.md`, under "Unreleased".

By contributing, you agree that your contribution is published under the [MIT licence](LICENSE).

## The principles of the kit

- **Minimal**: no hook, no script, no access key, no database in the kit. A new file is discussed
  in an issue first.
- **For everyone**: plain Markdown, no symbolic link, no folder specific to one agent (`.claude/`,
  `.codex/`), no step reserved for one operating system, no fixed agent name.
- **Readable by a beginner**: no jargon. A technical term is explained in one sentence.
- **One source**: the "What goes where" table lives in the kit's `AGENTS.md`, and nowhere else.
- **Neutral**: nothing personal, no data about a real person.

The details for agents working on this repository are in [AGENTS.md](AGENTS.md).
