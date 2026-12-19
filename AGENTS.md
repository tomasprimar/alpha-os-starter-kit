# AGENTS.md — alpha-os-starter-kit

Instructions for any agent working on this repository. It holds the Alpha OS starter kit: the
skeleton of a context system (the user's context, rules and memory in files any AI agent rereads
each session), for someone moving from a chat window to an agent in their own files. Public, under
the MIT licence.

## Layout

- `kit/my-workspace/` (English) and `kit/mon-workspace/` (French): what people receive, exactly.
  Written for a beginner who must be able to read and understand every file.
- `README.md` (English) and `README.fr.md` (French): the public presentation and installation guide.
- `scripts/`: the three commands below. `dist/`: the built zips, never committed.

## Commands

| Command | Does |
| --- | --- |
| `./scripts/verify.sh` | Checks both kits are complete, coherent, neutral and in step with each other. Touches no service. GitHub also runs it on each pull request. |
| `./scripts/deploy.sh` | Runs `verify`, refuses if `kit/` has uncommitted changes, builds `dist/alpha-os-starter-kit-en.zip`, `dist/alpha-os-starter-kit-fr.zip` and `dist/VERSION`. Uploads nothing. |
| `./scripts/rollback.sh [commit]` | Rebuilds the zips from an earlier version. |

## Releasing a version

Only when the maintainer asks for it.

1. In `CHANGELOG.md`, move the "Unreleased" entries under a version number and a date.
2. Commit, push, then run `./scripts/deploy.sh`.
3. `gh release create vX.Y.Z dist/alpha-os-starter-kit-en.zip dist/alpha-os-starter-kit-fr.zip`,
   with the changelog entries as notes. Keep these two file names: the download links of the READMEs
   point to them in the latest release.

To undo a bad release, delete it on GitHub: the previous one becomes the latest again.

## Rules for the kit

- **Two languages, one kit.** Any change to one language is made in the other in the same pass.
  `verify` compares the number of headings, list items and table rows of each pair of files; it does
  not check the meaning.
- Minimal on purpose: no hook, no script, no key, no database. Adding a file to the kit needs the
  maintainer's agreement.
- One source of truth: the "What goes where" (« Où va quoi ») table lives in each kit's `AGENTS.md`
  only. Skills read it and never copy it.
- Every note carries a header, in this order: `type`, `area`, `summary`, `created`, `created_by`,
  `updated`, `status` (French: `type`, `domaine`, `resume`, `cree_le`, `cree_par`, `modifie_le`,
  `statut`). A skill has `name` and `description` instead. No hook writes them: the agent does, and
  the end-of-session skill catches the notes changed by hand.
- Plain Markdown, any agent, any computer: no symbolic link, no agent-only folder, no step written
  for one operating system only, no fixed agent name. The kit's `AGENTS.md` tells the agent to read
  each `SKILL.md` header at the start of a session. Dictation is optional.
- Backup: when the user's folder has a remote, the end-of-session skill pulls then pushes after the
  save point. No pull at the start of a session: the user's manual edits must win.
- The only placeholders are `{{FIRST_NAME}}` and `{{SYSTEM_NAME}}` (French: `{{PRENOM}}` and
  `{{NOM_DU_SYSTEME}}`), filled by the installer.
- In French, a skill is a « procédure », never a « recette ».
- The kit works with no one beside the user: no step assumes a coach.
- Neutral: never anything personal, nor any data about a real person.
- A change to the kit is tested by a real installation in an empty folder before it is released.
