# Alpha OS — kit de démarrage

[English](README.md) · **Français**

**Un système de contexte pour travailler avec l'IA : ton contexte vit dans tes propres fichiers,
et n'importe quel agent peut le lire.**

Tout ce qu'une IA doit savoir pour bien travailler avec toi (ton activité, tes clients, tes
règles, ce qui s'est déjà passé) est écrit dans un dossier de ton ordinateur, en simples fichiers
texte. L'agent relit ce dossier à chaque session : la conversation ne repart plus de zéro. Tu
changes d'agent, le dossier reste.

Ce kit en est la version de base, pensée pour débuter : un dossier vide, rangé en six parties,
et un installateur que l'agent suit lui-même. Aucun terminal à apprendre, aucune clé d'accès,
aucune base de données. Il existe en français et en anglais.

## Ce qu'il te faut

- Un ordinateur : Mac, Windows, Linux ou Chromebook.
- Un agent d'IA qui travaille dans tes fichiers : Claude (application de bureau, onglet Code, ou
  Claude Code), Codex (application ChatGPT ou en ligne de commande), ou tout agent qui lit
  `AGENTS.md`.
- Facultatif : [Obsidian](https://obsidian.md), pour lire et modifier tes fichiers
  confortablement, et git, pour les points de sauvegarde (l'agent t'explique comment
  l'installer s'il manque).

## Installer

1. **Télécharge** [alpha-os-starter-kit-fr.zip](https://github.com/tomasprimar/alpha-os-starter-kit/releases/latest/download/alpha-os-starter-kit-fr.zip),
   puis dézippe-le : un dossier `mon-workspace` apparaît.
2. **Renomme-le** avec le nom que tu veux donner à ton système (ou laisse l'agent te proposer
   « Alpha »).
3. **Range-le** dans ton dossier personnel. Sur Mac, **pas** dans iCloud Drive, ni dans Bureau
   ou Documents s'ils sont synchronisés par iCloud. Sur Chromebook, dans « Fichiers Linux ».
4. **Ouvre ton agent sur ce dossier** et dis-lui : « installe mon workspace ».
5. Réponds à ses questions, une à la fois : ton prénom, ton activité, le nom de ton système, puis
   quelques questions sur ce que tu fais. Tu peux en passer.
6. Ensuite, ouvre le même dossier dans Obsidian : « Ouvrir un dossier comme coffre ».

Si l'installation est interrompue, redis « installe mon workspace » : l'agent
reprend là où il s'était arrêté.

## Au quotidien

| Quand | Ce que tu dis à l'agent |
| --- | --- |
| À chaque session | Ouvre l'agent dans ce dossier |
| Pour lui apprendre ton activité | « lance l'interview » |
| À la fin de chaque session | « on termine » |
| Après avoir fait une tâche une fois avec lui | « fais-en un skill » |
| Environ une fois par mois | « fais la maintenance » |

Dépose dans `1-inbox/` ce que tu n'as pas le temps de ranger : la fin de session s'en occupe.

## Ce qu'il y a dans le dossier

```
mon-workspace/
├── AGENTS.md          les règles de l'agent, et la table « Où va quoi »
├── CLAUDE.md          une ligne qui renvoie à AGENTS.md
├── MEMORY.md          le journal des sessions
├── INSTALLATION.md    l'installateur, rangé dans les archives une fois l'installation faite
├── 1-inbox/           ce qui vient d'arriver, pas encore rangé
├── 2-projets/         ce qui a un début et une fin
├── 3-domaines/        ce qui dure : ton activité, l'administratif, ta vie perso
├── 4-ressources/      ta bibliothèque, dont la documentation du système (alpha-os/)
├── 5-outils/          les procédures de l'agent (skills) et les modèles de fiches
└── 6-archives/        ce qui est terminé ou abandonné
```

Le système repose sur trois idées :

- **Trois fichiers, jamais mélangés** : `AGENTS.md` dit comment agir, un `CONTEXT.md` par domaine
  dit ce qui est vrai, `MEMORY.md` raconte ce qui s'est passé.
- **Des procédures écrites** (les *skills*) : une tâche qui revient, décrite une fois, que
  l'agent refait de la même façon. Trois sont fournies : `interview`, `fin` (le rangement de fin
  de session, que tu renommes si tu veux) et `maintenance`.
- **L'agent propose, tu valides** : il prépare, tu envoies ; il demande avant de supprimer ; il
  n'invente ni prix, ni date, ni nom ; aucun mot de passe dans les fichiers.

Pour comprendre le pourquoi et le comment, et les évolutions possibles, lis
[`4-ressources/alpha-os/alpha-os.md`](kit/mon-workspace/4-ressources/alpha-os/alpha-os.md), ou
demande simplement à ton agent.

## Ton dossier t'appartient

Une fois installé, ton système est à toi : modifie-le comme tu veux. Quand une nouvelle version
du kit sort, rien ne change chez toi automatiquement ; lis la
[liste des changements](CHANGELOG.md) (en anglais) et reprends à la main ce qui t'intéresse (ton agent peut
le faire avec toi).

Le kit ne contient ni raccourci, ni dossier propre à un agent, ni étape réservée à un système : le
même dossier marche partout. Testé avec Claude Code et Codex ; Windows et Chromebook n'ont pas
encore été testés sur un vrai appareil, tes retours sont bienvenus.

## Contribuer

Une idée, un problème, une installation qui s'est mal passée : ouvre une
[issue](https://github.com/tomasprimar/alpha-os-starter-kit/issues). Pour proposer une modification, lis [CONTRIBUTING.md](CONTRIBUTING.md) (en
anglais ; tu peux écrire en français).

## Licence

[MIT](LICENSE) : tu peux utiliser, copier, modifier, partager et même vendre ce kit, à une seule
condition : garder la mention de copyright et la licence dans les copies.

Créé par Thomas Primard, [Nujai Creative](https://nujai-creative.com).
