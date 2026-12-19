---
name: maintenance
description: La révision complète du système, à faire environ une fois par mois. À lancer quand la personne dit « fais la maintenance », « révise le système » ou « /maintenance ». Fait le tour du dossier, propose un plan de rangement et de nettoyage, et ne change rien avant son oui.
---

# Maintenance

But : que le système reste propre, juste et court. Le skill de fin range une session ; la
maintenance regarde tout le dossier, une fois par mois environ.

Elle se fait en deux temps. D'abord tu fais le tour **sans rien changer**. Puis tu présentes
un plan court, la personne dit oui, non, ou au cas par cas, et tu fais seulement ce qu'elle a
validé. La table « Où va quoi » d'`AGENTS.md` est la seule référence pour ranger : relis-la
maintenant, ne la recopie pas ici.

## 1. Faire le tour, sans rien changer

Note ce que tu trouves, point par point.

1. **Secrets.** Un mot de passe, une clé d'accès ou un numéro de carte écrit dans un fichier.
   C'est le seul point urgent : il passera en tête du plan. Ne recopie jamais le secret dans
   ta réponse, donne seulement le fichier.
2. **L'inbox.** Chaque élément de `1-inbox/` (sauf son `LISEZ-MOI.md`) : ce que c'est, et
   où la table l'envoie.
3. **Ce qui est mal placé.** Un fichier à la racine qui n'est pas un fichier du système, un
   dossier que la table ne prévoit pas, un fichier seul
   à la racine d'un des dossiers `2-projets/` à `6-archives/` au lieu d'avoir son dossier,
   un projet ou une ressource sans sa note, un dossier vide, deux fiches
   sur le même sujet, un même fait écrit à deux endroits.
4. **Ce qui n'a rien à faire dans le système.** Les fichiers lourds (vidéos, archives, gros
   dossiers de photos, plus de 20 Mo environ) alourdissent la sauvegarde : ils vivent mieux
   à l'extérieur, avec leur emplacement noté dans la fiche qui en parle. Pareil pour ce qui ne
   sert pas le travail.
5. **Les projets.** Un projet terminé, ou sans activité depuis longtemps : à archiver, ou à
   mettre en pause ? Demande, ne décide pas.
6. **Les fiches.** L'en-tête est complet et dans l'ordre, le `resume` dit encore ce que
   contient la fiche, le `statut` dit vrai. Une ligne de `## Ouvert` de plus de trois mois :
   est-elle encore d'actualité ? Un chemin cité qui n'existe plus.
7. **`AGENTS.md`.** Lis-le en entier. Une règle devenue fausse ; deux règles qui se
   contredisent ou disent la même chose ; un fait (un prix, un nom, une date) qui devrait être
   dans un `CONTEXT.md` ; une règle que les sessions récentes ne respectent pas. S'il dépasse
   200 lignes (à 10 % près), ou si une règle ne change plus ta façon d'agir, propose de couper.
8. **`MEMORY.md`.** C'est un fichier temporaire. Une entrée de plus de cinq lignes ; un fait
   durable resté dans le journal au lieu de son `CONTEXT.md` ; une proposition de « À
   confirmer » qui attend depuis longtemps. Propose de réécrire les entrées de plus d'un
   mois : ce qui dure part à sa place, le reste s'efface (l'historique des points de
   sauvegarde le garde). Le fichier doit rester sous 100 lignes, à 10 % près.
9. **Les skills.** Chaque dossier de `5-outils/skills/` a un `SKILL.md` dont le `name` est
   le nom du dossier et qui a une `description` ; ses sections suivent le modèle
   `5-outils/modeles/SKILL.md` ; les chemins qu'il cite existent ; deux skills ne font pas la
   même chose. Cherche aussi dans `MEMORY.md` les problèmes notés
   pendant un skill.
10. **La sauvegarde.** `git status --short` répond. Le dernier point de sauvegarde
    (`git log -1 --format=%cd`) date de moins d'une semaine. Si le dossier est relié à une
    sauvegarde en ligne, il y a été envoyé.

Puis pose une seule question : « Un skill t'a-t-il posé problème ces derniers temps ? » Pour
chaque problème qu'elle cite, ou que tu as trouvé dans le journal, prépare la modification
du skill : ce qui change, en une phrase, avant et après.

## 2. Le plan

Un message court :

- en tête, s'il y en a, les secrets trouvés et ce qu'il faut en faire (les effacer du
  fichier, et changer le mot de passe ou la clé là où ils servent) ;
- puis une liste numérotée, par groupes : **Ranger**, **Sortir du système**, **Nettoyer**,
  **Règles et journal**, **Skills**. Une ligne par action : quoi, où, et pourquoi en
  quelques mots ;
- quinze actions au plus. S'il y en a davantage, garde les plus utiles et dis que le reste
  viendra à la prochaine maintenance.

Termine par : « Je fais tout, rien, ou on regarde au cas par cas ? »

## 3. Faire ce qui est validé

- Seulement ce qu'elle a validé. Ce qu'elle refuse, laisse-le et ne le repropose pas avant
  la prochaine maintenance.
- Pour déplacer, utilise `git mv` (ou `mv` si le fichier n'est pas encore sauvegardé).
- **Supprimer** demande un oui pour chaque fichier ; archiver dans `6-archives/` n'est pas
  supprimer, et c'est le choix par défaut.
- **Sortir du système** : déplace seulement vers l'endroit qu'elle désigne, et note le nouvel
  emplacement dans la fiche concernée.
- **Modifier `AGENTS.md` ou un skill** : écris exactement la modification qu'elle a
  acceptée. Si un dossier ou un skill change de nom, mets à jour, dans le même passage, la
  table « Où va quoi » et tous les skills qui le citent.
- Quand tu modifies une fiche, mets son `modifie_le` à la date du jour.

## 4. Journal et sauvegarde

En haut du journal de `MEMORY.md`, une entrée de cinq lignes au plus, qui commence par
« Maintenance » : la date, ce qui a été fait, ce qui a été laissé pour plus tard.

Puis un point de sauvegarde :

```bash
git add -A
git commit -m "Maintenance du système"
```

Si le dossier est relié à une sauvegarde en ligne (`git remote -v` affiche une adresse),
envoie-la aussi : `git pull --rebase`, puis `git push`. Si une commande échoue, arrête-toi et
dis-le : ne force rien.

## 5. Compte rendu

Cinq lignes au plus : ce qui a été fait, ce qui attend sa réponse, et la date conseillée de
la prochaine maintenance, dans un mois environ.
