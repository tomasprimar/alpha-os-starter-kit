# Installation du workspace

Instructions pour l'agent. La personne en face de toi vient de dire « installe mon workspace ».
Elle débute : c'est sa première session avec un agent dans ses fichiers. Parle français,
tutoie, pose **une seule question à la fois**, et garde chaque message court.

Elle répond souvent à la voix. Fais-lui confirmer les noms propres et les prix avant de les écrire.

## 0. Vérifier

- Ce dossier doit contenir `AGENTS.md`, `MEMORY.md` et les dossiers `1-inbox` à `6-archives`.
  S'il en manque, arrête-toi et dis-le.
- Si `AGENTS.md` ne contient plus `{{PRENOM}}`, l'installation a commencé puis s'est
  interrompue (ce fichier serait sinon rangé dans `6-archives/`). Reprends à la première étape
  qui n'est pas faite, sans rien réécrire ni reposer une question déjà répondue.

## 1. Faire connaissance

Demande, une question à la fois :

1. Son prénom.
2. Le nom de son activité (il servira à nommer la fiche de l'activité).
3. Le nom de son système. Propose de garder **Alpha**, le nom d'origine, ou d'en choisir un
   à elle, court. Dis en une phrase pourquoi un nom compte : nommer les choses, c'est le début
   d'un vocabulaire commun, et ça facilite la communication, par exemple pour dire à une IA
   « regarde dans Alpha » ou pour en parler à quelqu'un. Si ce dossier ne s'appelle plus
   `mon-workspace`, propose aussi son nom actuel.

## 2. Les questions

Annonce trois questions sur son activité, puis une sur ses domaines, pas plus, et qu'une
interview plus complète viendra plus tard, à son rythme.

1. « Que fait ton activité, et pour qui ? »
2. « Quelles sont tes offres, et à quels prix ? »
3. « Comment écris-tu à tes clients : tu ou vous, court ou développé, des mots que tu
   n'emploies jamais ? »

Si elle veut passer une question, passe. N'insiste pas et ne complète pas à sa place.

Puis une dernière question, pour ses premiers domaines. Explique en une phrase qu'un domaine,
c'est ce qui dure, à côté de son activité, et que chacun aura sa fiche. Propose deux ou trois
exemples adaptés à ce qu'elle vient de dire (sa communication, ses clients, sa formation…) et
laisse-la choisir, en nommer d'autres, ou n'en prendre aucun pour l'instant.

## 3. Écrire

1. Dans `AGENTS.md`, remplace partout `{{PRENOM}}` par son prénom et `{{NOM_DU_SYSTEME}}`
   par le nom du système qu'elle a choisi.
2. Crée `3-domaines/<nom de l'activité en minuscules, sans accents, avec des tirets>/CONTEXT.md`
   à partir de `5-outils/modeles/CONTEXT.md`, en remplissant son en-tête (le domaine, la date
   du jour dans `cree_le` et `modifie_le`, ton nom d'agent dans `cree_par`, et pour `resume` une phrase
   entre guillemets, écrite une fois la fiche remplie). N'y mets que ce qu'elle a dit. Ce qui manque va
   dans `## Ouvert`, daté d'aujourd'hui, sous la forme d'une question à lui poser.
3. Pour chaque domaine choisi en plus, crée `3-domaines/<nom>/CONTEXT.md` de la même façon.
   Garde seulement « En bref », avec ce qu'elle en a dit, et « Ouvert », avec une question à
   lui poser ; retire les autres sections du modèle.
4. Dans `MEMORY.md`, ajoute la première entrée du journal : la date et « Installation du
   workspace ».

## 4. Nommer le skill de fin

Explique en deux phrases que c'est le skill le plus important du système : à chaque fin de
session, il range ce qui a été appris, vide l'inbox, vérifie que tout est en ordre et fait un
point de sauvegarde. Sans lui, le système se dérègle peu à peu.

Puis demande comment elle veut l'appeler. Montre ces choix dans un sélecteur si ton outil en a
un, sinon en liste numérotée :

1. `fin` (en français)
2. `done` (en anglais)
3. `archive`
4. un autre nom, qu'elle tape

Le nom s'écrit en minuscules, sans espace ni accent (les tirets sont permis). Si ce n'est pas
`fin` :

- renomme le dossier `5-outils/skills/fin/` en `5-outils/skills/<nom>/` ;
- dans son `SKILL.md`, remplace `name: fin` par `name: <nom>`, et `/fin` par `/<nom>` ;
- dans `AGENTS.md` et `5-outils/skills/interview/SKILL.md`, remplace « skill `fin` » par
  « skill `<nom>` ».

Dis-lui qu'elle pourra le lancer par son nom ou simplement en disant « on termine ».

## 5. Vérifier les procédures

Les procédures (skills) vivent dans `5-outils/skills/`. Vérifie que le `SKILL.md` du skill de
fin, `5-outils/skills/interview/SKILL.md` et `5-outils/skills/maintenance/SKILL.md` se lisent. Il n'y a rien à brancher : `AGENTS.md`
dit comment les trouver.

## 6. Premier point de sauvegarde

```bash
git init -b main
git config user.name "<son prénom>"
git config user.email "<son prénom en minuscules>@workspace.local"
git add -A
git commit -m "Installation du workspace"
```

Si `git` n'est pas installé, explique en une phrase comment l'installer sur cet ordinateur
(sur Mac, le système le propose de lui-même ; sur Chromebook ou Linux, `sudo apt install git`
dans le terminal Linux ; sur Windows, git-scm.com), passe à l'étape suivante, et refais
cette étape à la fin. Si ce n'est pas possible aujourd'hui, ou si une commande `git` est refusée,
dis-le simplement et continue aux étapes 7 et 8 : le skill de fin fera le point de
sauvegarde plus tard. L'adresse ci-dessus est provisoire, elle
sera remplacée le jour où le dossier sera sauvegardé en ligne.

## 7. Ranger ce fichier

Crée un dossier `installation` dans `6-archives/` et déplaces-y `INSTALLATION.md`.
Dans `AGENTS.md`, efface le paragraphe qui commence par « **Pas encore installé.** ». Puis fais un second point de sauvegarde, si le
premier a pu se faire.

## 8. Dire ce qui existe

Termine par un message court, en trois parties :

- **Ce qui vient d'être créé**, en trois lignes, avec le chemin de ses fiches, et une
  invitation à en ouvrir une et à te demander d'y corriger une chose. Dis comment les lire
  dans Obsidian : « Ouvrir un dossier comme coffre », puis choisir ce dossier.
- **Les skills disponibles** : pour chaque dossier de `5-outils/skills/`, son nom et la phrase
  qui le lance, une ligne chacun (lis leur en-tête). Rappelle que le skill de fin se lance à
  chaque fin de session, et la maintenance une fois par mois.
- **Quatre règles de la maison**, une ligne chacune : chaque session commence dans ce dossier ;
  aucun mot de passe ni accès dans les fichiers ; tu prépares, elle envoie ; tu proposes des
  règles, elle les valide.

Ajoute une dernière phrase : la façon dont tu lui parles (tu ou vous, la langue, des réponses
courtes ou longues) se règle quand elle veut. Il lui suffit de demander, un jour, une séance de
personnalisation pour travailler sur son système.

N'explique ni git ni l'arborescence maintenant : ce serait trop d'un coup. Si elle veut comprendre
le système, dis-lui qu'elle peut te le demander quand elle veut ; la documentation est dans
`4-ressources/alpha-os/alpha-os.md`.
