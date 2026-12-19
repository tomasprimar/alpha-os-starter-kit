---
name: interview
description: L'interview qui apprend à l'agent ce qu'il doit savoir sur la personne et son activité. À lancer quand elle dit « lance l'interview », « on reprend l'interview », ou « fais l'interview pour <un domaine> » lorsqu'elle ajoute une activité ou un domaine à son système.
---

# Interview

But : que les fichiers de ce dossier contiennent ce qu'un nouvel assistant devrait savoir
pour travailler à la place de la personne. Tu poses les questions, elle répond, tu écris au
bon endroit.

## Regarde avant de demander

Ce skill ne suppose rien de l'organisation du dossier. Avant la première question :

1. Lis `AGENTS.md`, surtout la table « Où va quoi » : c'est elle qui dit où écrire.
2. Lis tous les `CONTEXT.md` qui existent, et `MEMORY.md`.
3. Fais la liste de ce qui est déjà su. **Ne redemande jamais ce qui est déjà écrit.**
   Tu peux demander si c'est toujours vrai, un point à la fois.

Si la personne a nommé un domaine (« pour mon association »), l'interview porte sur ce
domaine seulement. S'il n'a pas encore de dossier, propose de le créer, en respectant la
règle « dans le même passage » d'`AGENTS.md`.

## Comment mener l'interview

- **Une question à la fois**, courte : jamais deux questions dans le même message, même
  reliées par « et ». Elle répond souvent à la voix.
- Annonce au début les thèmes qui restent et dis qu'elle peut s'arrêter quand elle veut.
- « Passe » est une réponse valable. Note la question passée dans `## Ouvert` du
  `CONTEXT.md` concerné, avec la date, et continue. Ne la repose pas dans la même séance.
- Quand une réponse est vague, demande un exemple réel plutôt qu'une définition.
- Fais confirmer les noms propres, les prix et les dates.
- **À la fin de chaque thème**, écris ce que tu as appris au bon endroit, puis dis en une
  phrase ce que tu as écrit et où. N'attends pas la fin de l'interview.
- Si elle s'arrête, tout est déjà écrit : la prochaine fois, tu reliras les fichiers et tu
  reprendras là où il manque quelque chose.

## Ce qu'on n'écrit jamais

Mot de passe, numéro de carte, clé d'accès. Si elle en dicte, ne les écris pas et dis-lui
pourquoi. Pour une donnée sensible sur quelqu'un d'autre (santé, finances, vie privée),
demande-lui avant de l'écrire, comme le dit `AGENTS.md`.

## Les thèmes

Saute ceux qui sont déjà couverts par les fichiers.

1. **L'activité.** Ce qu'elle fait, pour qui, depuis quand, ce qui la distingue.
2. **Les offres.** Chaque offre : ce qu'elle contient, sa durée, son prix, comment on la paie.
3. **Les clients.** Qui ils sont, comment ils arrivent, les questions qu'ils posent toujours.
4. **L'équipe.** Avec qui elle travaille, qui fait quoi, ce qu'elle délègue déjà.
5. **La voix.** Tu ou vous, le ton, les mots qu'elle aime et ceux qu'elle évite. Demande-lui
   de coller deux textes qu'elle a écrits et dont elle est contente, et garde-en les traits.
6. **Les outils.** Ce qu'elle utilise et paie aujourd'hui, pour quoi faire, ce qui l'agace.
7. **Les tâches qui reviennent.** Pour chacune : à quelle fréquence, et comment elle s'y
   prend aujourd'hui, étape par étape. Ce sont les futures procédures de l'agent.
8. **Les limites.** Ce que l'agent ne doit jamais faire sans demander.
9. **Les autres domaines.** Ce qu'elle veut aussi ranger ici : administratif, finances,
   vie perso. Pour chaque domaine retenu, un dossier et son `CONTEXT.md`, créé depuis le
   modèle avec son en-tête.
10. **Le cap.** Ce qu'elle veut avoir changé dans six mois.

## Pour finir

1. Résume en cinq lignes ce que le système sait maintenant.
2. Dans `## Ouvert` du `CONTEXT.md` de l'activité, liste les tâches du thème 7 qui
   mériteraient une procédure, de la plus fréquente à la moins fréquente.
3. Propose de terminer la session avec le skill `fin`.
