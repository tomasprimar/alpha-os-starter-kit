---
type: ressource
resume: "Documentation de la méthode Alpha OS : principes, origine, fonctionnement du système et évolutions possibles au-delà du kit de démarrage."
cree_le: 2026-12-10
cree_par: nujai-creative
modifie_le: 2026-12-19
statut: actif
---

# Alpha OS

Alpha OS est un **système de contexte** pour travailler avec l'IA. Le contexte, les règles et la
mémoire de l'utilisateur vivent dans des fichiers texte simples, rangés dans un seul dossier qu'il
possède. N'importe quel agent peut ouvrir ce dossier et travailler à partir de lui.

Le contexte, c'est tout ce qu'une IA doit savoir pour travailler juste avec quelqu'un : son
activité, ses clients, ses offres, sa façon d'écrire, ses règles, ce qui s'est déjà passé. Sans
lui, l'IA répond avec des connaissances générales. Dans une fenêtre de discussion, on le redonne
à chaque conversation, ou l'outil en garde une partie chez lui, hors de portée. Un système de
contexte l'écrit une fois, le range à une place précise, le tient à jour, et le fait relire par
l'agent à chaque session. C'est ce que fait ce dossier.

Ce document s'adresse à la fois à l'utilisateur et à l'agent qui travaille dans le dossier. Il
décrit les principes de la méthode, son origine, le fonctionnement du système installé par le
kit de démarrage, et les évolutions possibles. Sa lecture est facultative : le système
fonctionne sans. Les règles d'action restent dans `AGENTS.md`, qui prime en cas de désaccord.

Le système installé peut porter un autre nom, choisi à l'installation. Alpha est le nom
d'origine de la méthode.

## 1. Principes

### Le contexte appartient à l'utilisateur

Un système d'IA utile a trois parties :

| Partie | Ce que c'est | Propriétaire | Durée de vie |
| --- | --- | --- | --- |
| Le modèle | L'intelligence : Claude, GPT, Gemini… | Un éditeur | Remplacé tous les quelques mois |
| Les outils | L'application qui fait travailler le modèle, ses procédures | Des éditeurs, et l'utilisateur | Change tous les mois |
| Le contexte | L'activité, les clients, les règles, l'historique | **L'utilisateur** | Grandit, ne périme pas |

Dans une fenêtre de discussion, chaque conversation repart de zéro, et ce que l'outil retient
vit chez l'éditeur, où l'utilisateur ne peut ni le lire, ni le corriger, ni l'emporter. Alpha OS
porte sur la troisième partie : un contexte écrit dans des fichiers, sur l'ordinateur de
l'utilisateur. C'est la seule partie qui ne se remplace pas.

### Toute IA peut s'y brancher

Les fichiers sont du texte simple, lisible par n'importe quel éditeur de texte. N'importe quel
agent peut donc travailler dans le dossier : Claude, Codex, ou un modèle qui n'existe pas
encore. L'agent change, le dossier reste.

Une IA à « zéro rétention », qui ne conserve rien de ce qu'on lui envoie, fonctionne aussi bien :
elle n'a pas besoin de mémoire propre, puisque la mémoire est dans les fichiers, relus à chaque
session.

Règle qui en découle : **ce qui doit durer s'écrit dans le dossier**, jamais dans la mémoire
privée d'une application. Critère : un autre agent, ouvrant ce dossier demain, trouverait-il
l'information et agirait-il de la même façon ?

### Le rôle de l'utilisateur se déplace

L'agent exécute une part croissante du travail. Le rôle de l'utilisateur devient
d'**organiser** (chaque chose à sa place), de **relire** (ce que l'agent prépare, avant envoi) et
de **donner la direction** (le but, le destinataire, le ton).

Sans ce travail, l'agent produit quand même, mais à partir de connaissances générales : le
résultat devient générique. Ce qui le rend juste et reconnaissable, c'est le contexte, les choix
et les corrections de l'utilisateur, écrits au bon endroit.

## 2. Origine

Alpha OS a été créé en 2026 par Nujai Creative, d'abord pour son propre travail : une
organisation où plusieurs agents d'IA partagent les mêmes fichiers, les mêmes règles et la même
mémoire. Le système complet s'est enrichi d'automatismes, de contrôles et d'une base de données.

Le kit de démarrage en est la version de base : les mêmes principes, sans la machinerie. Le
rangement en six dossiers s'inspire de la méthode PARA de Tiago Forte (Projets, Domaines,
Ressources, Archives), conçue pour les humains et bien adaptée aux agents.

## 3. Fonctionnement

### Trois fichiers, jamais mélangés

| Fichier | Contient | Limite et règle |
| --- | --- | --- |
| `AGENTS.md` | Le comportement : comment l'agent doit agir | **200 lignes au plus.** Aucun client, prix ni état de projet : ce sont des faits |
| `CONTEXT.md` | Les faits durables d'un domaine ; une note par projet joue le même rôle | Un fait s'y écrit dès qu'il est vrai. Ce qui reste à faire va dans `## Ouvert` |
| `MEMORY.md` | Le journal, session par session | **100 lignes au plus.** Temporaire : les vieilles entrées se réécrivent, ce qui dure part à sa place |

Un fait n'a qu'une place. Mélanger les trois fichiers fait perdre à l'agent le lieu où chercher,
et produit deux versions d'un même fait qui finissent par se contredire. Une information encore
vraie le mois suivant n'a pas sa place dans `MEMORY.md`.

### Six dossiers, adaptables

| Dossier | Usage |
| --- | --- |
| `1-inbox/` | Ce qui vient d'arriver et n'est pas encore rangé |
| `2-projets/` | Un travail avec un début et une fin |
| `3-domaines/` | Ce qui dure : l'activité, l'administratif, la vie personnelle |
| `4-ressources/` | La bibliothèque commune à tout le système (ce document y est rangé) |
| `5-outils/` | Les procédures de l'agent et les modèles de fiches |
| `6-archives/` | Ce qui est terminé ou abandonné : on archive plutôt que de supprimer |

La table « Où va quoi » d'`AGENTS.md` est la seule référence de rangement. Les six dossiers sont
un point de départ : l'utilisateur peut en créer, en renommer ou en regrouper. L'agent met alors à
jour la table et les procédures qui citent le chemin, dans le même passage.

Chaque fiche commence par un en-tête (type, résumé, dates, statut) qui permet de savoir ce
qu'elle contient sans l'ouvrir en entier.

### Les procédures (skills)

Une procédure, ou **skill**, est une tâche récurrente écrite une fois pour que l'agent la refasse
de la même façon. Chacune est un fichier `SKILL.md` lisible par l'utilisateur, dans
`5-outils/skills/`. Elle se crée après avoir fait la tâche une fois avec l'agent (« fais-en un
skill »), à partir du modèle de `5-outils/modeles/`.

### Les trois procédures de base

- **`interview`** : l'agent pose des questions, une à la fois (activité, offres, clients, voix,
  tâches récurrentes) et écrit les réponses au bon endroit. Se relance pour un nouveau domaine.
- **La procédure de fin** (`fin` par défaut, ou le nom choisi à l'installation) : la plus
  importante. En fin de session, elle range ce qui a été appris, vide l'inbox, vérifie le système
  et fait un point de sauvegarde. Sans elle, le système se dérègle progressivement.
- **`maintenance`** : environ une fois par mois, la révision complète du dossier. L'agent fait le
  tour sans rien modifier, présente un plan court et n'exécute que ce qui est validé.

### Les points de sauvegarde

Le dossier conserve l'historique de ses fichiers avec git. Un **point de sauvegarde** enregistre
l'état du dossier à un instant donné : tout état sauvegardé peut être retrouvé, et une erreur
annulée. La procédure de fin en fait un à chaque session.

### L'inbox

Ce qui arrive sans pouvoir être rangé tout de suite (un document, des photos, une note rapide) se
dépose dans `1-inbox/`. En fin de session, l'agent range chaque élément selon la table « Où va
quoi », et demande en cas de doute.

### L'agent propose, l'utilisateur valide

Principe central du système :

- **L'agent prépare, l'utilisateur envoie.** Email, publication, facture : brouillon seulement.
- **L'agent propose, l'utilisateur valide.** Une nouvelle règle dans `AGENTS.md` ou dans une
  procédure se propose en une phrase et ne s'écrit qu'après accord.
- **L'agent demande avant de supprimer.**
- **L'agent n'invente rien.** Un prix, une date ou un nom inconnu se demande.

Une correction ponctuelle se note. La même correction demandée deux fois devient une règle,
proposée par l'agent.

## 4. Périmètre du kit

Le kit est conçu pour **une personne, sur son propre ordinateur, avec l'IA de son choix, sans
complexité technique** : pas de terminal à apprendre, pas de clé d'accès, pas de base de données,
pas d'automatisme caché. C'est un système de contexte de base, accessible à tous.

Ce n'est pas une application, mais un dossier, quelques conventions et trois procédures. Ce n'est
pas non plus une bibliothèque de prompts : la valeur tient au contexte sur lequel les procédures
s'appuient.

Le kit est volontairement minimal. Les habitudes d'usage viennent avant tout ajout : un contrôle
ajouté sur un système qui n'est pas rangé ne mesure que du bruit.

## 5. Évolutions possibles

Aucune de ces étapes n'est nécessaire. Ce sont des ouvertures, à envisager une à la fois, une fois
les habitudes installées.

- **Brancher les procédures sur l'application.** Certaines applications d'IA (Claude Desktop,
  par exemple) ont leur propre liste de skills, lancés en tapant `/`. On peut leur indiquer
  l'emplacement des procédures pour qu'elles apparaissent dans ce menu, sans les déplacer de
  `5-outils/skills/`.
- **Une sauvegarde en ligne.** Relier le dossier à une copie privée en ligne (GitHub, par
  exemple). Le dossier survit alors à la perte de l'ordinateur et peut s'ouvrir ailleurs. La
  procédure de fin envoie déjà la sauvegarde dès que ce lien existe.
- **Les hooks.** De petits automatismes déclenchés seuls, par exemple à chaque point de
  sauvegarde : signer les fiches modifiées, bloquer un mot de passe avant son envoi, refuser un
  rangement incorrect. Ils remplacent des vérifications que l'agent fait aujourd'hui à la main.
- **Une base de données.** Les fichiers conviennent aux mots : règles, contexte, décisions. Ils
  conviennent mal aux listes et aux chiffres qu'il faut filtrer, additionner ou afficher en
  direct : clients, factures, statuts, rendez-vous. Une base de données branchée au système, que
  l'agent lit et écrit, rend ces données dynamiques et utilisables ailleurs : un site internet,
  un espace client, une liste d'envoi. Le partage est strict : la base fait foi sur les montants
  et les statuts, les fichiers sur le récit.
- **Le système sur un serveur (VPS).** Une copie du dossier sur un petit serveur loué en ligne,
  pour qu'un agent y travaille même ordinateur éteint, ou réponde depuis un téléphone. Une
  sauvegarde en ligne est alors nécessaire pour garder les copies synchronisées.
- **Faire évoluer le kit.** Le kit d'origine s'améliore avec le temps ; il est public, avec la
  liste de ses changements : github.com/tomasprimar/alpha-os-starter-kit. Le dossier installé, lui,
  appartient à l'utilisateur : une nouveauté se reprend à la main, en connaissance de cause,
  sans écraser ce qui a été construit.
- **Au-delà.** Plusieurs agents qui partagent le même dossier, des contrôles hebdomadaires
  automatiques : la machinerie du système complet, utile quand l'activité le demande.

## 6. Demandes types

| Besoin | Demande à l'agent |
| --- | --- |
| Comprendre une partie du système | « Explique-moi à quoi sert `MEMORY.md` » |
| Choisir une prochaine étape | « Lis la documentation Alpha OS : quelle évolution a du sens pour moi ? » |
| Adapter les dossiers | « Je veux un dossier pour mes formations, propose-moi où » |
| Créer une procédure | « Fais-en un skill », juste après avoir fait la tâche avec l'agent |
| Réviser le système | « Fais la maintenance » |

---

Nujai Creative · hello@nujai-creative.com · kit libre sous licence MIT :
github.com/tomasprimar/alpha-os-starter-kit
