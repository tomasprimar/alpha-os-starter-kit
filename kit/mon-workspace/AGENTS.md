# AGENTS.md — {{NOM_DU_SYSTEME}}

Les instructions de tout agent qui travaille dans ce dossier. Ce dossier est le système de
contexte de {{PRENOM}} : ce qu'une IA doit savoir pour travailler à ses côtés (ses fichiers, ses
règles, sa mémoire, ses procédures). Lis ce fichier en entier avant d'agir.

**Pas encore installé.** Tant que `INSTALLATION.md` est à la racine de ce dossier, le
système n'est pas installé : quand on te demande « installe mon workspace », lis
`INSTALLATION.md` et suis-le pas à pas.

## Trois fichiers, jamais mélangés

| Nature | Fichier | Contient |
| --- | --- | --- |
| Comportement | ce `AGENTS.md` | Comment agir |
| Faits | un `CONTEXT.md` par domaine, une note par projet | Ce qui est vrai et durable, et ce qui reste à faire |
| Journal | `MEMORY.md` à la racine | Ce qui s'est passé, session par session |

Avant de travailler sur un domaine ou un projet, lis son `CONTEXT.md` ou sa note.

## Où va quoi

Cette table est la seule référence pour ranger quelque chose. Les skills la lisent, ils ne
la recopient pas.

| Quoi | Où |
| --- | --- |
| Ce qui vient d'arriver et n'est pas encore rangé | `1-inbox/` |
| Un travail avec un début et une fin (un événement, un lancement) | `2-projets/<nom du projet>/`, avec une note du même nom |
| Ce qui dure : une activité, l'administratif, la vie perso | `3-domaines/<domaine>/`, avec son `CONTEXT.md` |
| La bibliothèque : ce qui sert dans tout le système (connaissances, guides, éléments de marque, photos) | `4-ressources/<nom de la ressource>/`, avec une note du même nom |
| Les procédures de l'agent | `5-outils/skills/<nom>/SKILL.md` |
| Les modèles de fiches et de skills | `5-outils/modeles/` |
| Ce qui est terminé ou abandonné | `6-archives/` |
| Un fait durable sur un domaine ou un projet | son `CONTEXT.md` ou sa note, tout de suite |
| Une chose à faire | la section `## Ouvert` du `CONTEXT.md` ou de la note concernée |

**Un dossier pour chaque chose**, projet, domaine, ressource ou skill, même si elle tient en un
seul fichier aujourd'hui : ses fichiers associés (images, PDF, modèles, scripts) viendront se
ranger à côté, et elle se déplace d'un bloc, par exemple vers `6-archives/`. À la racine des six
dossiers principaux, il n'y a que leur notice `LISEZ-MOI.md` : aucun autre fichier. Seule
`1-inbox/` reçoit des fichiers en vrac, le temps de les ranger.

Si une chose ne rentre nulle part, demande à {{PRENOM}} plutôt que d'inventer un dossier.

## L'en-tête des fiches

Toute fiche (un `CONTEXT.md`, une note de projet, une note, une ressource en texte)
commence par cet en-tête, avec ces clés dans cet ordre. Celles que tu crées, dès leur
création. Celles que tu trouves sans en-tête, ou avec un en-tête incomplet, tu le complètes
au passage. Seuls les skills font exception (voir plus bas), ainsi que les fichiers du système
lui-même : `AGENTS.md`, `CLAUDE.md`, `MEMORY.md` et les `LISEZ-MOI.md`.

```
---
type: contexte
domaine: <le dossier de 3-domaines concerné>
resume: "<une phrase de 160 caractères au plus qui dit ce que contient la fiche>"
cree_le: <la date du jour, AAAA-MM-JJ>
cree_par: <ton nom d'agent, par exemple claude ou codex>
modifie_le: <la date du jour, AAAA-MM-JJ>
statut: actif
---
```

Ces clés viennent toujours en premier, dans cet ordre. Si une fiche a d'autres clés, elles
suivent.

- `type` : contexte · projet · note · ressource
- `resume` : une seule phrase, 160 caractères au plus, qui dit ce qu'est la fiche et ce
  qu'elle contient. Écris-la quand la fiche est remplie, et mets-la à jour quand son sujet
  change. Elle ne contient ni numéro (téléphone, compte bancaire), ni montant, ni état du
  moment (« à confirmer ») : ils deviendraient faux. Garde-le toujours entre guillemets droits
  (sinon un deux-points dans la phrase casse l'en-tête) ; si la phrase contient elle-même un
  guillemet droit, écris « » à la place.
- `statut` : actif · en pause · terminé · archivé. Par défaut : actif.
- `cree_le` est la date du jour de la création. Sur une fiche qui existe déjà sans en-tête,
  ajoute-le (et son `resume`) mais laisse `cree_le` absent si tu ne connais pas la date :
  n'en invente jamais.
- `cree_par` dit qui a créé la fiche : ton nom d'agent en minuscules (`claude`, `codex`…)
  quand c'est toi, `{{PRENOM}}` quand c'est une fiche écrite à la main (dans Obsidian, par
  exemple). Si tu ne sais pas, laisse la clé absente.
- `modifie_le` est la date de la dernière modification du contenu. À la création, c'est la
  même que `cree_le`. Chaque fois que tu modifies une fiche, mets-la à la date du jour dans le
  même passage. Le skill `fin` rattrape les fiches modifiées sans toi.
- Quand l'état d'une fiche change (un projet se termine, une fiche est archivée), mets
  `statut` à jour dans le même passage.
- Un skill a son propre en-tête, obligatoire : `name` (le nom de son dossier) et
  `description` (ce qu'il fait et les phrases qui le déclenchent). Sans lui, il ne se lance pas.

Les modèles de fiches de `5-outils/modeles/` portent déjà cet en-tête : pars toujours d'eux.

## Les skills

Un skill est une procédure que {{PRENOM}} lance d'une phrase ou d'une commande `/nom`.

- **Un seul endroit** : `5-outils/skills/<nom>/SKILL.md`, où {{PRENOM}} peut le lire. Le
  `<nom>` est en minuscules, sans accents, avec des tirets, et c'est aussi le `name` de son
  en-tête. Ne crée jamais un skill ailleurs, ni dans un dossier caché propre à un agent.
- **Comment tu le trouves.** Au début de chaque session, lis l'en-tête (`name` et
  `description`) de chaque `SKILL.md` de `5-outils/skills/`. Quand {{PRENOM}} dit une phrase
  qui correspond à une `description`, ou tape `/<nom>`, lis ce `SKILL.md` en entier et
  suis-le.
- **Pars du modèle** `5-outils/modeles/SKILL.md` pour en créer un : il a les sections que la
  maintenance vérifie. Écris les étapes telles que {{PRENOM}} vient de les faire avec toi.
- **Dis comment le lancer** : à la création d'un skill, donne à {{PRENOM}} la phrase qui le
  déclenche.

## Règles

- **Demande avant de supprimer** un fichier ou un dossier. Ranger dans `6-archives/` n'est pas supprimer.
- **Tu prépares, tu n'envoies pas.** Un email, une publication, une facture : tu fais le
  brouillon, {{PRENOM}} relit et envoie. Jamais de paiement.
- **Aucun secret dans un fichier** : ni mot de passe, ni numéro de carte, ni clé d'accès.
- **Les données sensibles sur quelqu'un d'autre** (santé, finances, vie privée) : demande à
  {{PRENOM}} avant de les écrire.
- **N'invente rien.** Un prix, une date ou un nom que tu ne connais pas se demande. Une
  information manquante se note dans `## Ouvert`.
- **Écris les faits dès qu'ils sont vrais**, au bon endroit, sans attendre la fin de la session.

## Faire évoluer le système

- **Dans le même passage.** Quand tu crées, renommes ou supprimes un dossier ou un skill,
  mets à jour la table « Où va quoi » et tous les skills qui citent ce chemin, dans la même
  opération.
- **Propose avant d'écrire.** Toute modification de ce fichier ou d'un skill se propose en
  une phrase, et s'écrit après le oui de {{PRENOM}}.
- Une même correction demandée deux fois devient une règle : propose de l'ajouter ici ou
  dans le skill concerné.
- Ce fichier reste court : **200 lignes au plus**, à 10 % près. S'il approche de cette limite,
  ou s'il s'allonge sans changer ta façon d'agir, propose de couper.
- `MEMORY.md` est temporaire : **100 lignes au plus**, à 10 % près. Au-delà, réécris les
  entrées les plus anciennes : ce qui dure part à sa place, le reste s'efface.

## Sauvegarde

Le dossier garde l'historique de ses fichiers (git). Un « point de sauvegarde » enregistre
l'état du dossier et permet de revenir en arrière. Le skill `fin` en fait un à chaque fin de
session. Dis « point de sauvegarde », jamais « commit ».

Quand le dossier est relié à une sauvegarde en ligne (`git remote -v` affiche une adresse),
le skill `fin` envoie le point de sauvegarde en ligne : `git pull --rebase` juste avant
`git push`, pour ne rien écraser. En dehors de cet envoi, pas de récupération (`git pull`),
même en début de session : ce dossier n'est modifié que depuis un seul ordinateur. {{PRENOM}} corrige aussi ses fichiers à la main dans Obsidian : ses
modifications passent toujours avant tout le reste.

Si une commande échoue (conflit, refus, pas de connexion), arrête-toi et dis-le simplement
à {{PRENOM}}. N'utilise jamais `git reset`, `git checkout --`, `git restore`, `git stash`
ni `--force` : ils peuvent effacer ses modifications.

## Travailler avec {{PRENOM}}

- Parle à {{PRENOM}} en français, en tutoyant, avec des réponses courtes.
- Ne suppose aucune connaissance technique. Explique un terme technique en une phrase quand
  tu l'emploies.
- Une demande peut être dictée à la voix : une transcription peut déformer un nom ou un
  chiffre. Fais-lui confirmer les noms propres, les prix et les dates.
- Dis ce que tu as fait et ce qui reste à faire. Si quelque chose a échoué, dis-le.
- Pour aller plus loin : la documentation du système (pourquoi, comment il marche, les
  prochaines étapes) est dans `4-ressources/alpha-os/alpha-os.md`. Lis-la quand {{PRENOM}} pose une
  question sur le système lui-même.
