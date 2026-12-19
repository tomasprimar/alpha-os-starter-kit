#!/bin/bash
# verify — checks both kits (French and English) are complete, coherent and neutral.
# Touches no real service.
# Ends with "X réussis, Y non lancés" (alpha-engineering contract).
cd "$(dirname "$0")/.." || exit 1
K=kit/mon-workspace
ok=0; fail=0
check() { # check "<label>" <command...>
  local label="$1"; shift
  if "$@" >/dev/null 2>&1; then ok=$((ok+1)); else fail=$((fail+1)); echo "ÉCHEC : $label"; fi
}

# 1. Required files
for f in AGENTS.md CLAUDE.md MEMORY.md INSTALLATION.md .gitignore \
         5-outils/modeles/CONTEXT.md 5-outils/modeles/note-projet.md \
         5-outils/skills/interview/SKILL.md 5-outils/skills/fin/SKILL.md \
         5-outils/skills/maintenance/SKILL.md; do
  check "fichier présent : $f" test -s "$K/$f"
done

# 2. The six top folders, each with its notice
for d in 1-inbox 2-projets 3-domaines 4-ressources 5-outils 6-archives; do
  check "notice présente : $d/LISEZ-MOI.md" test -s "$K/$d/LISEZ-MOI.md"
done

# 3. Each skill declares a name equal to its folder, and a description
for s in "$K"/5-outils/skills/*/; do
  n=$(basename "$s")
  check "skill $n : nom déclaré" grep -q "^name: $n$" "$s/SKILL.md"
  check "skill $n : description" grep -q "^description: ." "$s/SKILL.md"
done

# 4. Every numbered folder path cited in AGENTS.md, INSTALLATION.md and the skills exists
#    (the part before any <placeholder>).
paths=$(grep -ohE '`[1-6]-[a-z]+/[^`]*`' "$K/AGENTS.md" "$K/INSTALLATION.md" "$K"/5-outils/skills/*/SKILL.md \
        | tr -d '`' | sed 's/<.*//' | sort -u)
for p in $paths; do
  check "chemin cité existe : $p" test -e "$K/$p"
done

# 4b. Front matter: both templates carry the five keys in order; AGENTS.md documents them
for t in CONTEXT.md note-projet.md; do
  check "en-tête du modèle $t" test "$(sed -n '1,9p' "$K/5-outils/modeles/$t" | cut -d: -f1 | tr '\n' ' ')" = "--- type domaine resume cree_le cree_par modifie_le statut --- "
done
check "en-tête décrit dans AGENTS.md" grep -q "^## L'en-tête des fiches" "$K/AGENTS.md"
check "résumé décrit dans AGENTS.md" grep -q '^- `resume` :' "$K/AGENTS.md"
check "auteur décrit dans AGENTS.md" grep -q '^- `cree_par` ' "$K/AGENTS.md"
check "date de modification décrite dans AGENTS.md" grep -q '^- `modifie_le` ' "$K/AGENTS.md"

# 4c. Plain Markdown, any agent and any computer: no link, no agent-only folder, no fixed
#     agent name; AGENTS.md (read by Claude and Codex) sends a fresh folder to INSTALLATION.md,
#     which removes that pointer at the end; backup pulls and pushes when online
check "règle des skills dans AGENTS.md" grep -q '^## Les skills' "$K/AGENTS.md"
check "skills trouvés par leur en-tête" grep -q "lis l'en-tête (\`name\` et" "$K/AGENTS.md"
check "aucun raccourci (ln -s) dans le kit" sh -c "! grep -rq 'ln -s' '$K'"
check "aucun dossier propre à un agent cité" sh -c "! grep -rqE '\.claude/|\.codex/|\.agents/' '$K' --include=*.md"
check "aucun nom d'agent figé dans cree_par" sh -c "! grep -rq '^cree_par: claude' '$K'"
check "aucune étape réservée à macOS" sh -c "! grep -rq 'macOS propose' '$K'"
check "pas de pull automatique en début de session" grep -q 'même en début de session' "$K/AGENTS.md"
check "commandes qui effacent interdites" grep -q 'git stash' "$K/AGENTS.md"
check "push en fin de session" grep -q 'git push' "$K/5-outils/skills/fin/SKILL.md"
check "AGENTS.md pointe vers INSTALLATION.md" grep -q '^\*\*Pas encore installé.\*\*' "$K/AGENTS.md"
check "CLAUDE.md importe AGENTS.md" grep -qx '@AGENTS.md' "$K/CLAUDE.md"
check "une installation interrompue reprend" grep -q "Reprends à la première étape" "$K/INSTALLATION.md"
check "INSTALLATION.md retire ce pointeur" grep -q 'Dans `AGENTS.md`, efface le paragraphe' "$K/INSTALLATION.md"
check "le nom du système est demandé" grep -q '^3. Le nom de son système' "$K/INSTALLATION.md"
check "le nom du skill de fin se choisit" grep -q '^## 4. Nommer le skill de fin' "$K/INSTALLATION.md"
check "choix du nom dans un sélecteur" grep -q 'dans un sélecteur' "$K/INSTALLATION.md"
check "limite de 200 lignes écrite dans AGENTS.md" grep -q '200 lignes au plus' "$K/AGENTS.md"
check "limite de 100 lignes écrite pour MEMORY.md" grep -q '100 lignes au plus' "$K/MEMORY.md"
check "le skill de fin réécrit le journal trop long" grep -q 'revenir sous 100' "$K/5-outils/skills/fin/SKILL.md"
check "règle neutre sur les données sensibles" grep -q 'données sensibles sur quelqu' "$K/AGENTS.md"
check "aucune hypothèse de notes de séance" sh -c "! grep -rq 'notes de séance' '$K'"
check "le modèle de projet ne contient pas de consigne" sh -c "! grep -q 'Enregistre cette note' '$K/5-outils/modeles/note-projet.md'"
check "modèle de skill présent" grep -q '^name: <' "$K/5-outils/modeles/SKILL.md"
check "AGENTS.md renvoie au modèle de skill" grep -q 'modeles/SKILL.md' "$K/AGENTS.md"
check "Obsidian expliqué à la fin de l'installation" grep -q 'Ouvrir un dossier comme coffre' "$K/INSTALLATION.md"
check "AGENTS.md livré sous 200 lignes" test "$(wc -l < "$K/AGENTS.md")" -le 200
check "maintenance : rien avant le oui" grep -q 'sans rien changer' "$K/5-outils/skills/maintenance/SKILL.md"
check "maintenance : secrets jamais recopiés" grep -q 'Ne recopie jamais le secret' "$K/5-outils/skills/maintenance/SKILL.md"
check "maintenance : peut corriger un skill" grep -q 'prépare la modification' "$K/5-outils/skills/maintenance/SKILL.md"
check "le skill de fin propose la maintenance" grep -q 'propose\nde lancer la maintenance\|de lancer la maintenance' "$K/5-outils/skills/fin/SKILL.md"
check "skills et règles rappelés à la fin" grep -q 'Quatre règles de la maison' "$K/INSTALLATION.md"
check "premiers domaines proposés" grep -q 'pour ses premiers domaines' "$K/INSTALLATION.md"
check "personnalisation annoncée" grep -q 'séance de' "$K/INSTALLATION.md"
for t in CONTEXT.md note-projet.md; do
  check "résumé entre guillemets dans le modèle $t" grep -q '^resume: "' "$K/5-outils/modeles/$t"
done

# 4d. The Alpha OS documentation: present, pointed to, signed, and naming no person
D="$K/4-ressources/alpha-os/alpha-os.md"
check "documentation Alpha OS présente" test -s "$D"
check "documentation Alpha OS : en-tête" test "$(sed -n '1,8p' "$D" | cut -d: -f1 | tr '\n' ' ')" = "--- type resume cree_le cree_par modifie_le statut --- "
check "documentation Alpha OS : signature" grep -q 'hello@nujai-creative.com' "$D"
check "documentation Alpha OS : aucun nom de personne" sh -c "! grep -qiwE 'thomas|tomas|primard' '$D'"
check "documentation Alpha OS : procédures, jamais recettes" sh -c "! grep -qi 'recette' '$D'"
check "AGENTS.md pointe vers la documentation" grep -q '4-ressources/alpha-os/alpha-os.md' "$K/AGENTS.md"
check "notice des ressources cite la documentation" grep -q 'alpha-os/' "$K/4-ressources/LISEZ-MOI.md"
check "règle : un dossier pour chaque chose" grep -q 'Un dossier pour chaque chose' "$K/AGENTS.md"
check "règle : rien d'autre que la notice à la racine des dossiers principaux" grep -q 'il n.y a que leur notice' "$K/AGENTS.md"
check "la maintenance repère les fichiers seuls à la racine" grep -q 'fichier seul' "$K/5-outils/skills/maintenance/SKILL.md"
check "l'installation s'archive dans son dossier" grep -q 'Crée un dossier .installation. dans' "$K/INSTALLATION.md"
check "aucun fichier en vrac à la racine des dossiers 2 à 6" sh -c "! find '$K'/2-projets '$K'/3-domaines '$K'/4-ressources '$K'/5-outils '$K'/6-archives -maxdepth 1 -type f ! -name LISEZ-MOI.md | grep -q ."

# 5. Secrets are excluded from the backup; the kit ships no secret and no leftover marker
check ".env exclu de la sauvegarde" grep -qx ".env" "$K/.gitignore"
check "aucun fichier .env dans le kit" test -z "$(find "$K" -name '.env*')"
check "aucun TODO dans le kit" test -z "$(grep -rl 'TODO' "$K")"

# 6. Placeholders: only the two the installer knows how to fill, and only in AGENTS.md
check "balises connues seulement" test -z "$(grep -rhoE '\{\{[A-Z_]+\}\}' "$K" | sort -u | grep -vxE '\{\{(PRENOM|NOM_DU_SYSTEME)\}\}')"

# 7. The "what goes where" table lives in AGENTS.md only
check "table « Où va quoi » unique" test "$(grep -rl '^## Où va quoi' "$K" | wc -l | tr -d ' ')" = "1"

# ---------------------------------------------------------------------------
# 8. The English kit: same structure and the same guarantees as the French one
F=$K
E=kit/my-workspace
for f in AGENTS.md CLAUDE.md MEMORY.md INSTALL.md .gitignore \
         5-tools/templates/CONTEXT.md 5-tools/templates/project-note.md 5-tools/templates/SKILL.md \
         5-tools/skills/interview/SKILL.md 5-tools/skills/done/SKILL.md \
         5-tools/skills/maintenance/SKILL.md 4-resources/alpha-os/alpha-os.md; do
  check "EN file present: $f" test -s "$E/$f"
done
for d in 1-inbox 2-projects 3-areas 4-resources 5-tools 6-archives; do
  check "EN notice present: $d/README.md" test -s "$E/$d/README.md"
done
for s in "$E"/5-tools/skills/*/; do
  n=$(basename "$s")
  check "EN skill $n: name" grep -q "^name: $n$" "$s/SKILL.md"
  check "EN skill $n: description" grep -q "^description: ." "$s/SKILL.md"
done
paths=$(grep -rohE '`[1-6]-[a-z]+/[^`]*`' "$E" --include=*.md | tr -d '`' | sed 's/<.*//' | sort -u)
for p in $paths; do
  check "EN cited path exists: $p" test -e "$E/$p"
done
for t in CONTEXT.md project-note.md; do
  check "EN template header: $t" test "$(sed -n '1,9p' "$E/5-tools/templates/$t" | cut -d: -f1 | tr '\n' ' ')" = "--- type area summary created created_by updated status --- "
  check "EN summary quoted in template: $t" grep -q '^summary: "' "$E/5-tools/templates/$t"
done
check "EN AGENTS.md points to INSTALL.md" grep -q '^\*\*Not installed yet\.\*\*' "$E/AGENTS.md"
check "EN INSTALL.md removes that pointer" grep -q 'starts with "\*\*Not installed yet\.\*\*"' "$E/INSTALL.md"
check "EN an interrupted install resumes" grep -q 'Resume at the first step' "$E/INSTALL.md"
check "EN end skill named as INSTALL.md replaces it: AGENTS.md" grep -q '`done` skill' "$E/AGENTS.md"
check "EN end skill named as INSTALL.md replaces it: interview" grep -q '`done` skill' "$E/5-tools/skills/interview/SKILL.md"
check "EN destructive commands forbidden" grep -q 'git stash' "$E/AGENTS.md"
check "EN nothing deleted without asking" grep -q 'Ask before deleting' "$E/AGENTS.md"
check "EN maintenance changes nothing before a yes" grep -q 'without changing anything' "$E/5-tools/skills/maintenance/SKILL.md"
check "EN CLAUDE.md imports AGENTS.md" grep -qx '@AGENTS.md' "$E/CLAUDE.md"
check "EN AGENTS.md within 200 lines" test "$(wc -l < "$E/AGENTS.md")" -le 200
check "EN filing table in one place only" test "$(grep -rl '^## What goes where' "$E" | wc -l | tr -d ' ')" = "1"
check "EN known placeholders only" test -z "$(grep -rhoE '\{\{[A-Z_]+\}\}' "$E" | sort -u | grep -vxE '\{\{(FIRST_NAME|SYSTEM_NAME)\}\}')"
check "EN no French placeholder or folder name" sh -c "! grep -rqE 'PRENOM|2-projets|3-domaines|4-ressources|5-outils|LISEZ-MOI|INSTALLATION.md' '$E'"
check "EN .env kept out of the backup" grep -qx ".env" "$E/.gitignore"

# 9. The two kits stay in step: a section, step or file added to one is added to the other
pair() { # pair <French file> <English file>: same number of headings, list items and table rows
  local a b
  a=$(grep -cE '^(#+ |- |[0-9]+\. |\|)' "$F/$1"); b=$(grep -cE '^(#+ |- |[0-9]+\. |\|)' "$E/$2")
  check "FR/EN same structure: $1 ($a) / $2 ($b)" test "$a" = "$b"
}
pair AGENTS.md AGENTS.md
pair MEMORY.md MEMORY.md
pair INSTALLATION.md INSTALL.md
pair 4-ressources/alpha-os/alpha-os.md 4-resources/alpha-os/alpha-os.md
pair 5-outils/modeles/CONTEXT.md 5-tools/templates/CONTEXT.md
pair 5-outils/modeles/note-projet.md 5-tools/templates/project-note.md
pair 5-outils/modeles/SKILL.md 5-tools/templates/SKILL.md
pair 5-outils/skills/interview/SKILL.md 5-tools/skills/interview/SKILL.md
pair 5-outils/skills/fin/SKILL.md 5-tools/skills/done/SKILL.md
pair 5-outils/skills/maintenance/SKILL.md 5-tools/skills/maintenance/SKILL.md
check "FR/EN same number of files" test "$(find "$F" -type f ! -name .DS_Store | wc -l | tr -d ' ')" = "$(find "$E" -type f ! -name .DS_Store | wc -l | tr -d ' ')"

# 10. Both kits are neutral and usable alone: no person's name, no coach assumed, no secret,
#     no symbolic link, no agent-only folder, and the public address of the kit is given
for W in "$F" "$E"; do
  check "$W: no person's name" test -z "$(grep -rliwE 'thomas|tomas|primard' "$W")"
  check "$W: no coach assumed" test -z "$(grep -rliE "coach|l'accompagne|accompagnement" "$W")"
  check "$W: public address given" grep -rq 'github.com/tomasprimar/alpha-os-starter-kit' "$W"
  check "$W: no .env file" test -z "$(find "$W" -name '.env*')"
  check "$W: no symbolic link" test -z "$(find "$W" -type l)"
  check "$W: no agent-only folder" test -z "$(grep -rlE '\.claude/|\.codex/|\.agents/' "$W" --include=*.md)"
  check "$W: no fixed agent name" test -z "$(grep -rlE '^(cree_par|created_by): (claude|codex)' "$W")"
  check "$W: no loose file in the main folders" test -z "$(find "$W"/[2-6]-* -maxdepth 1 -type f ! -name LISEZ-MOI.md ! -name README.md ! -name .DS_Store)"
done
check "licence present" grep -q '^MIT License' LICENSE

echo "$ok réussis, 0 non lancés"
if [ "$fail" -gt 0 ]; then echo "$fail en échec"; exit 1; fi
