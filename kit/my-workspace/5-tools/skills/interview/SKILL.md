---
name: interview
description: The interview that teaches the agent what it needs to know about the person and their activity. Run it when they say "start the interview", "let's resume the interview", or "do the interview for <an area>" when they add an activity or an area to their system.
---

# Interview

Goal: the files in this folder contain what a new assistant would need to know to work in the
person's place. You ask the questions, they answer, you write in the right place.

## Look before you ask

This skill assumes nothing about how the folder is organised. Before the first question:

1. Read `AGENTS.md`, especially the "What goes where" table: it says where to write.
2. Read every `CONTEXT.md` that exists, and `MEMORY.md`.
3. List what is already known. **Never ask again for what is already written.** You may ask
   whether it is still true, one point at a time.

If the person named an area ("for my club"), the interview covers that area only. If it has no
folder yet, offer to create it, following the "in the same pass" rule of `AGENTS.md`.

## How to run the interview

- **One question at a time**, and a short one: never two questions in the same message, even
  joined by "and". They often answer by voice.
- At the start, announce the themes that remain and say they can stop whenever they like.
- "Skip" is a valid answer. Note the skipped question in the `## Open` section of the relevant
  `CONTEXT.md`, with the date, and carry on. Do not ask it again in the same sitting.
- When an answer is vague, ask for a real example rather than a definition.
- Have proper names, prices and dates confirmed.
- **At the end of each theme**, write what you learned in the right place, then say in one
  sentence what you wrote and where. Do not wait for the end of the interview.
- If they stop, everything is already written: next time, you will reread the files and pick up
  where something is missing.

## What is never written

Password, card number, access key. If they dictate one, do not write it and tell them why. For
sensitive data about someone else (health, finances, private life), ask them before writing it,
as `AGENTS.md` says.

## The themes

Skip those the files already cover.

1. **The activity.** What they do, for whom, since when, what sets it apart.
2. **The offers.** Each offer: what it includes, how long it takes, its price, how it is paid.
3. **The clients.** Who they are, how they arrive, the questions they always ask.
4. **The team.** Who they work with, who does what, what they already delegate.
5. **The voice.** Formal or casual, the tone, the words they like and those they avoid. Ask them
   to paste two texts they wrote and are happy with, and keep their traits.
6. **The tools.** What they use and pay for today, what for, what annoys them.
7. **Recurring tasks.** For each one: how often, and how they go about it today, step by step.
   These are the agent's future procedures.
8. **The limits.** What the agent must never do without asking.
9. **The other areas.** What else they want to keep here: admin, finances, personal life. For
   each area chosen, a folder and its `CONTEXT.md`, created from the template with its header.
10. **The direction.** What they want to have changed in six months.

## To finish

1. Sum up in five lines what the system now knows.
2. In the `## Open` section of the activity's `CONTEXT.md`, list the tasks from theme 7 that
   would deserve a procedure, from the most frequent to the least frequent.
3. Suggest ending the session with the `done` skill.
