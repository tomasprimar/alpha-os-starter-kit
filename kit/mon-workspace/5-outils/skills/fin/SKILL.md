---
name: fin
description: Le rangement de fin de session. À lancer seulement quand la personne le demande, par « on termine », « fin de session » ou « /fin ». Range ce qui a été appris, vide l'inbox, vérifie le système et fait un point de sauvegarde. Ne jamais le lancer de soi-même.
---

# Fin de session

But : qu'une session se termine avec tout ce qui a été appris écrit au bon endroit, et un
point de sauvegarde. La prochaine session repart des fichiers, pas de cette conversation.

La table « Où va quoi » d'`AGENTS.md` est la seule référence pour ranger. Relis-la
maintenant. Ne la recopie pas ici.

## 1. Ce qui est vrai maintenant

Fais la liste de ce que cette session a établi et qui n'est pas encore écrit :

- une **décision** qui change la façon de travailler ;
- un **fait** sur un domaine, un projet ou un client (un prix, une date, un contact) ;
- une **chose à faire** ou une attente ;
- une information des fichiers devenue **fausse**.

Laisse de côté ce qui n'a pas abouti et ce qui est déjà bien écrit.

## 2. Ranger

- Un fait ou une chose à faire : écris-le dans le fichier que désigne la table, sans demander.
- Une information fausse : corrige-la ou efface-la. Pas de mention « obsolète ».
- Une décision sur la façon d'agir, ou une correction que la personne a faite deux fois :
  propose en une phrase la règle à ajouter dans `AGENTS.md` ou dans un skill, et attends
  son oui.

Un fait n'a qu'une place. Ne l'écris pas à deux endroits.

## 3. Vider l'inbox

Pour chaque élément de `1-inbox/` (sauf son `LISEZ-MOI.md`) : dis ce que c'est et où la
table l'envoie, puis déplace-le. Si tu hésites, demande. Ne supprime rien.

## 4. Vérifier le système

Relève chaque chemin de dossier ou de fichier cité dans `AGENTS.md` et dans les
`SKILL.md` de `5-outils/skills/`. Vérifie qu'il existe. Signale ceux qui n'existent plus
et propose la correction, sans l'écrire avant son oui.

Vérifie aussi les fiches créées ou modifiées depuis le dernier point de sauvegarde, par toi
ou à la main dans Obsidian : `git status --short` les liste (les fichiers `.md`, hors
`5-outils/skills/` et hors fichiers du système). Pour chacune :

- elle porte l'en-tête décrit dans `AGENTS.md`, toutes ses clés, dans l'ordre ; ajoute ce
  qui manque, sans inventer de date ;
- `modifie_le` est à la date du jour si son contenu a changé ;
- une fiche apparue sans que tu l'aies créée dans cette session a été écrite par la
  personne : son prénom va dans `cree_par` ;
- son `resume` dit encore ce qu'elle contient et son `statut` dit vrai.

Vérifie enfin les procédures : chaque dossier de `5-outils/skills/` contient un `SKILL.md`
dont l'en-tête a un `name` (le nom du dossier) et une `description`. Signale ce qui manque.

## 5. Le journal

En haut du journal de `MEMORY.md`, une entrée de cinq lignes au plus : la date, ce qui a
été fait, les fichiers modifiés. Rien qui soit déjà rangé ailleurs.

Si `MEMORY.md` dépasse alors 110 lignes, réécris les entrées les plus anciennes jusqu'à
revenir sous 100 : ce qui dure va à sa place (un fait dans son `CONTEXT.md`, une règle se
propose pour `AGENTS.md`), le reste s'efface. Dis-le en une ligne dans le compte rendu.

## 6. Point de sauvegarde

```bash
git add -A
git commit -m "<ce que la session a fait, en une phrase simple>"
```

Si le dossier est relié à une sauvegarde en ligne (`git remote -v` affiche une adresse),
envoie-la aussi : `git pull --rebase`, puis `git push`. Si une commande échoue, arrête-toi et
dis-le : ne force rien.

## 7. Compte rendu

Cinq lignes au plus : ce qui a été rangé et où, ce qui attend sa réponse, ce qui reste à
faire la prochaine fois, et la confirmation que le point de sauvegarde est fait.

Si le journal n'a aucune entrée « Maintenance » de moins d'un mois, ajoute une ligne : propose
de lancer la maintenance, qui fait le tour complet du système.
