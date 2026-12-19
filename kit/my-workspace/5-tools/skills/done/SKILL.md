---
name: done
description: The end-of-session tidy-up. Run it only when the person asks for it, with "let's wrap up", "end of session" or "/done". Files what was learned, empties the inbox, checks the system and makes a save point. Never run it on your own initiative.
---

# End of session

Goal: a session ends with everything that was learned written in the right place, and a save
point. The next session starts from the files, not from this conversation.

The "What goes where" table in `AGENTS.md` is the only reference for filing. Reread it now. Do
not copy it here.

## 1. What is true now

List what this session established and that is not written down yet:

- a **decision** that changes the way of working;
- a **fact** about an area, a project or a client (a price, a date, a contact);
- **something to do** or something being waited for;
- information in the files that has become **false**.

Leave out what came to nothing and what is already properly written.

## 2. File

- A fact or something to do: write it in the file the table points to, without asking.
- False information: correct it or erase it. No "obsolete" label.
- A decision about how to act, or a correction the person has made twice: propose in one sentence
  the rule to add to `AGENTS.md` or to a skill, and wait for their yes.

A fact has only one place. Do not write it in two.

## 3. Empty the inbox

For each item in `1-inbox/` (except its `README.md`): say what it is and where the table sends
it, then move it. If you are unsure, ask. Delete nothing.

## 4. Check the system

Collect every folder or file path cited in `AGENTS.md` and in the `SKILL.md` files of
`5-tools/skills/`. Check that each one exists. Report those that no longer do and propose the
correction, without writing it before they say yes.

Also check the notes created or changed since the last save point, by you or by hand in Obsidian:
`git status --short` lists them (the `.md` files, outside `5-tools/skills/` and apart from the
system's own files). For each one:

- it carries the header described in `AGENTS.md`, with all its keys, in order; add what is
  missing, without making up a date;
- `updated` is today's date if its content has changed;
- a note that appeared without you creating it in this session was written by the person: their
  first name goes in `created_by`;
- its `summary` still says what it contains and its `status` is true.

Finally, check the procedures: each folder in `5-tools/skills/` contains a `SKILL.md` whose
header has a `name` (the name of the folder) and a `description`. Report what is missing.

## 5. The journal

At the top of the journal in `MEMORY.md`, an entry of five lines at most: the date, what was
done, the files changed. Nothing that is already filed elsewhere.

If `MEMORY.md` then exceeds 110 lines, rewrite the oldest entries until it is back under 100:
what lasts goes to its place (a fact in its `CONTEXT.md`, a rule is proposed for `AGENTS.md`),
the rest is erased. Say so in one line of the report.

## 6. Save point

```bash
git add -A
git commit -m "<what the session did, in one simple sentence>"
```

If the folder is linked to an online backup (`git remote -v` shows an address), send it there
too: `git pull --rebase`, then `git push`. If a command fails, stop and say so: force nothing.

## 7. Report

Five lines at most: what was filed and where, what is waiting for their answer, what is left to
do next time, and confirmation that the save point is made.

If the journal has no "Maintenance" entry less than a month old, add a line: suggest running the
maintenance, which goes through the whole system.
