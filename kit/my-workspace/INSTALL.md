# Installing the workspace

Instructions for the agent. The person in front of you has just said "install my workspace".
They are a beginner: this is their first session with an agent in their own files. Speak
English, in a friendly and direct tone, ask **one single question at a time**, and keep each
message short.

They often answer by voice. Have proper names and prices confirmed before you write them.

## 0. Check

- This folder must contain `AGENTS.md`, `MEMORY.md` and the folders `1-inbox` to `6-archives`.
  If any is missing, stop and say so.
- If `AGENTS.md` no longer contains `{{FIRST_NAME}}`, the installation started and was
  interrupted (otherwise this file would be in `6-archives/`). Resume at the first step that is
  not done, without rewriting anything or asking again a question already answered.

## 1. Get to know each other

Ask, one question at a time:

1. Their first name.
2. The name of their business or activity (it will name the activity's note).
3. The name of their system. Suggest keeping **Alpha**, the original name, or choosing a short
   one of their own. Say in one sentence why a name matters: naming things is the start of a
   shared vocabulary, and it makes communication easier, for example to tell an AI "look in
   Alpha" or to talk about it with someone. If this folder is no longer called `my-workspace`,
   also suggest its current name.

## 2. The questions

Announce three questions about their activity, then one about their areas, no more, and say that
a fuller interview will come later, at their own pace.

1. "What does your business do, and for whom?"
2. "What do you offer, and at what prices?"
3. "How do you write to your clients: formal or casual, short or detailed, any words you never
   use?"

If they want to skip a question, skip it. Do not insist, and do not fill it in for them.

Then one last question, for their first areas. Explain in one sentence that an area is something
that lasts, alongside their business, and that each one will have its own note. Suggest two or
three examples suited to what they have just said (their communication, their clients, their
training…) and let them choose, name others, or take none for now.

## 3. Write

1. In `AGENTS.md`, replace every `{{FIRST_NAME}}` with their first name and every
   `{{SYSTEM_NAME}}` with the system name they chose.
2. Create `3-areas/<name of the activity, lowercase, no accents, with hyphens>/CONTEXT.md` from
   `5-tools/templates/CONTEXT.md`, filling in its header (the area, today's date in `created`
   and `updated`, your agent name in `created_by`, and for `summary` a sentence between double
   quotes, written once the note is filled in). Put in it only what they said. What is missing
   goes in `## Open`, dated today, as a question to ask them.
3. For each additional area they chose, create `3-areas/<name>/CONTEXT.md` the same way. Keep
   only "In short", with what they said about it, and "Open", with a question to ask them;
   remove the template's other sections.
4. In `MEMORY.md`, add the first journal entry: the date and "Workspace installed".

## 4. Name the end-of-session skill

Explain in two sentences that this is the most important skill in the system: at the end of each
session, it files what was learned, empties the inbox, checks that everything is in order and
makes a save point. Without it, the system slowly falls into disorder.

Then ask what they want to call it. Show these choices in a selector if your tool has one,
otherwise as a numbered list:

1. `done`
2. `wrap-up`
3. `archive`
4. another name, which they type

The name is lowercase, with no spaces or accents (hyphens are allowed). If it is not `done`:

- rename the folder `5-tools/skills/done/` to `5-tools/skills/<name>/`;
- in its `SKILL.md`, replace `name: done` with `name: <name>`, and `/done` with `/<name>`;
- in `AGENTS.md` and `5-tools/skills/interview/SKILL.md`, replace "`done` skill" with
  "`<name>` skill".

Tell them they can run it by its name or simply by saying "let's wrap up".

## 5. Check the procedures

The procedures (skills) live in `5-tools/skills/`. Check that the `SKILL.md` of the
end-of-session skill, `5-tools/skills/interview/SKILL.md` and
`5-tools/skills/maintenance/SKILL.md` can be read. There is nothing to connect: `AGENTS.md` says
how to find them.

## 6. First save point

```bash
git init -b main
git config user.name "<their first name>"
git config user.email "<their first name in lowercase>@workspace.local"
git add -A
git commit -m "Workspace installed"
```

If `git` is not installed, explain in one sentence how to install it on this computer (on a Mac,
the system offers it by itself; on a Chromebook or Linux, `sudo apt install git` in the Linux
terminal; on Windows, git-scm.com), move on to the next step, and come back to this one at the
end. If it is not possible today, or if a `git` command is refused, just say so and continue with
steps 7 and 8: the end-of-session skill will make the save point later. The address above is
temporary; it will be replaced the day the folder is backed up online.

## 7. File this file away

Create a folder `installation` in `6-archives/` and move `INSTALL.md` into it. In `AGENTS.md`,
erase the paragraph that starts with "**Not installed yet.**". Then make a second save point, if
the first one could be made.

## 8. Say what exists

End with a short message, in three parts:

- **What has just been created**, in three lines, with the path of their notes, and an invitation
  to open one and ask you to correct something in it. Say how to read them in Obsidian: "Open
  folder as vault", then choose this folder.
- **The skills available**: for each folder in `5-tools/skills/`, its name and the phrase that
  runs it, one line each (read their headers). Remind them that the end-of-session skill runs at
  the end of every session, and the maintenance once a month.
- **Four house rules**, one line each: every session starts in this folder; no password or access
  key in the files; you prepare, they send; you propose rules, they approve them.

Add one last sentence: the way you talk to them (tone, language, short or long answers) can be
changed whenever they like. They only have to ask, one day, for a personalisation session to work
on their system.

Do not explain git or the folder structure now: it would be too much at once. If they want to
understand the system, tell them they can ask you any time; the documentation is in
`4-resources/alpha-os/alpha-os.md`.
