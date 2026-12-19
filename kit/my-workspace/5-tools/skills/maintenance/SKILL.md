---
name: maintenance
description: The full review of the system, to do about once a month. Run it when the person says "run the maintenance", "review the system" or "/maintenance". Goes through the folder, proposes a plan to tidy and clean up, and changes nothing before they say yes.
---

# Maintenance

Goal: the system stays clean, accurate and short. The end-of-session skill tidies one session;
the maintenance looks at the whole folder, about once a month.

It is done in two stages. First you go through everything **without changing anything**. Then you
present a short plan, the person says yes, no, or case by case, and you do only what they
approved. The "What goes where" table in `AGENTS.md` is the only reference for filing: reread it
now, do not copy it here.

## 1. Go through everything, without changing anything

Note what you find, point by point.

1. **Secrets.** A password, an access key or a card number written in a file. This is the only
   urgent point: it goes at the top of the plan. Never repeat the secret in your answer, give
   only the file.
2. **The inbox.** Each item in `1-inbox/` (except its `README.md`): what it is, and where the
   table sends it.
3. **What is misplaced.** A file at the root that is not one of the system's files, a folder the
   table does not provide for, a loose file at the root of one of the folders `2-projects/` to
   `6-archives/` instead of having its own folder, a project or a resource without its note, an
   empty folder, two notes on the same subject, the same fact written in two places.
4. **What does not belong in the system.** Heavy files (videos, archives, large photo folders,
   more than about 20 MB) weigh down the backup: they are better off outside, with their location
   noted in the note that mentions them. The same goes for what does not serve the work.
5. **The projects.** A project that is finished, or has been inactive for a long time: archive it,
   or pause it? Ask, do not decide.
6. **The notes.** The header is complete and in order, the `summary` still says what the note
   contains, the `status` is true. A line in `## Open` more than three months old: is it still
   relevant? A cited path that no longer exists.
7. **`AGENTS.md`.** Read it in full. A rule that has become false; two rules that contradict each
   other or say the same thing; a fact (a price, a name, a date) that should be in a
   `CONTEXT.md`; a rule recent sessions do not follow. If it exceeds 200 lines (give or take
   10%), or if a rule no longer changes how you act, propose cuts.
8. **`MEMORY.md`.** It is a temporary file. An entry of more than five lines; a lasting fact left
   in the journal instead of its `CONTEXT.md`; a "To confirm" proposal that has been waiting for a
   long time. Propose rewriting the entries more than a month old: what lasts moves to its place,
   the rest is erased (the history of save points keeps it). The file must stay under 100 lines,
   give or take 10%.
9. **The skills.** Each folder in `5-tools/skills/` has a `SKILL.md` whose `name` is the name of
   the folder and which has a `description`; its sections follow the template
   `5-tools/templates/SKILL.md`; the paths it cites exist; no two skills do the same thing. Also
   look in `MEMORY.md` for problems noted while running a skill.
10. **The backup.** `git status --short` answers. The last save point (`git log -1 --format=%cd`)
    is less than a week old. If the folder is linked to an online backup, the save point was sent
    there.

Then ask one single question: "Has a skill given you trouble lately?" For each problem they
mention, or that you found in the journal, prepare the change to the skill: what changes, in one
sentence, before and after.

## 2. The plan

A short message:

- at the top, if there are any, the secrets found and what to do about them (erase them from the
  file, and change the password or key wherever it is used);
- then a numbered list, by group: **File**, **Move out of the system**, **Clean up**, **Rules and
  journal**, **Skills**. One line per action: what, where, and why in a few words;
- fifteen actions at most. If there are more, keep the most useful and say the rest will come at
  the next maintenance.

End with: "Shall I do everything, nothing, or go case by case?"

## 3. Do what was approved

- Only what they approved. Leave what they refuse, and do not propose it again before the next
  maintenance.
- To move, use `git mv` (or `mv` if the file is not in a save point yet).
- **Deleting** requires a yes for each file; archiving in `6-archives/` is not deleting, and it is
  the default choice.
- **Moving out of the system**: move only to the place they name, and note the new location in the
  relevant note.
- **Changing `AGENTS.md` or a skill**: write exactly the change they accepted. If a folder or a
  skill changes name, update, in the same pass, the "What goes where" table and every skill that
  cites it.
- When you change a note, set its `updated` to today's date.

## 4. Journal and backup

At the top of the journal in `MEMORY.md`, an entry of five lines at most, starting with
"Maintenance": the date, what was done, what was left for later.

Then a save point:

```bash
git add -A
git commit -m "System maintenance"
```

If the folder is linked to an online backup (`git remote -v` shows an address), send it there
too: `git pull --rebase`, then `git push`. If a command fails, stop and say so: force nothing.

## 5. Report

Five lines at most: what was done, what is waiting for their answer, and the suggested date of the
next maintenance, in about a month.
