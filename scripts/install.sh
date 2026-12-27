#!/usr/bin/env bash
# Copie les skills de ce dépôt (toutes catégories par défaut) vers une destination choisie.
#
# Usage :
#   scripts/install.sh <destination> [--category <nom>] [--dry-run] [--force]
#
# Destinations :
#   hermes            -> ~/.hermes/skills/<catégorie>/<skill>
#                        (structure par catégorie attendue par Hermes ;
#                         avant, seule la catégorie product était copiée
#                         dans ~/.hermes/skills/product)
#   agents            -> ~/.agents/skills/<skill>
#                        (à plat, format attendu par les outils type .agents/skills)
#   /chemin/explicite -> /chemin/explicite/<catégorie>/<skill>
#
# Options :
#   --category <nom>  n'installe que cette catégorie (par exemple security)
#   --dry-run         montre ce qui serait fait, sans rien écrire
#   --force           écrase un skill existant différent (sinon : signalé et passé)
#
# Un skill déjà présent et identique est passé sans bruit d'erreur.
# Un skill présent mais différent n'est jamais écrasé silencieusement.

set -euo pipefail

usage() {
    echo "Usage : $0 <hermes|agents|/chemin/destination> [--category <nom>] [--dry-run] [--force]" >&2
    exit 2
}

DEST_ARG=""
CATEGORY=""
DRY_RUN=0
FORCE=0
while [ "$#" -gt 0 ]; do
    case "$1" in
        --dry-run) DRY_RUN=1 ;;
        --force)   FORCE=1 ;;
        --category)
            shift
            [ "$#" -gt 0 ] || { echo "Option --category sans valeur." >&2; usage; }
            CATEGORY="$1"
            ;;
        --category=*) CATEGORY="${1#--category=}" ;;
        -*)        echo "Option inconnue : $1" >&2; usage ;;
        *)
            if [ -n "$DEST_ARG" ]; then
                echo "Destination en trop : $1" >&2; usage
            fi
            DEST_ARG="$1"
            ;;
    esac
    shift
done
[ -n "$DEST_ARG" ] || usage

# FLAT=1 : skills copiés à plat (destination agents).
# FLAT=0 : skills copiés sous <destination>/<catégorie>/<skill>.
case "$DEST_ARG" in
    hermes) DEST="$HOME/.hermes/skills"; FLAT=0 ;;
    agents) DEST="$HOME/.agents/skills"; FLAT=1 ;;
    *)      DEST="$DEST_ARG";            FLAT=0 ;;
esac

# Garde-fous : ne jamais installer à la racine ou directement dans $HOME.
case "$DEST" in
    ""|"/"|"$HOME"|"$HOME/")
        echo "Destination refusée (trop large) : '$DEST'" >&2
        exit 2
        ;;
esac

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SRC_DIR="$SCRIPT_DIR/../skills"
if [ ! -d "$SRC_DIR" ]; then
    echo "Source introuvable : $SRC_DIR" >&2
    exit 1
fi

# Catégories disponibles, puis sélection éventuelle.
available=""
for cat_path in "$SRC_DIR"/*/; do
    [ -d "$cat_path" ] || continue
    available="$available $(basename "$cat_path")"
done
if [ -z "$available" ]; then
    echo "Aucune catégorie de skills trouvée dans $SRC_DIR" >&2
    exit 1
fi

if [ -n "$CATEGORY" ]; then
    if [ ! -d "$SRC_DIR/$CATEGORY" ]; then
        echo "Catégorie inconnue : '$CATEGORY'. Catégories disponibles :$available" >&2
        exit 2
    fi
    categories="$CATEGORY"
else
    categories="$available"
fi

echo "Source      : $SRC_DIR"
echo "Destination : $DEST"
echo "Catégories  :$categories"
[ "$DRY_RUN" -eq 1 ] && echo "Mode        : dry-run (aucune écriture)"
echo

installed=0
skipped_identical=0
skipped_different=0

for category in $categories; do
    for skill_path in "$SRC_DIR/$category"/*/; do
        [ -d "$skill_path" ] || continue
        name="$(basename "$skill_path")"
        label="$category/$name"
        if [ "$FLAT" -eq 1 ]; then
            target="$DEST/$name"
        else
            target="$DEST/$category/$name"
        fi

        if [ -e "$target" ]; then
            if diff -rq "$skill_path" "$target" >/dev/null 2>&1; then
                echo "identique, passé : $label"
                skipped_identical=$((skipped_identical + 1))
                continue
            fi
            if [ "$FORCE" -eq 0 ]; then
                echo "DIFFÉRENT, passé (relancer avec --force pour écraser) : $label"
                skipped_different=$((skipped_different + 1))
                continue
            fi
            if [ "$DRY_RUN" -eq 1 ]; then
                echo "[dry-run] écraserait (différent, --force) : $label -> $target"
            else
                rm -rf "$target"
                mkdir -p "$(dirname "$target")"
                cp -R "$skill_path" "$target"
                echo "écrasé (--force) : $label -> $target"
            fi
            installed=$((installed + 1))
            continue
        fi

        if [ "$DRY_RUN" -eq 1 ]; then
            echo "[dry-run] copierait : $label -> $target"
        else
            mkdir -p "$(dirname "$target")"
            cp -R "$skill_path" "$target"
            echo "copié : $label -> $target"
        fi
        installed=$((installed + 1))
    done
done

echo
echo "Résumé : $installed à installer/installé(s), $skipped_identical identique(s) passé(s), $skipped_different différent(s) passé(s)."
if [ "$skipped_different" -gt 0 ]; then
    echo "Attention : des skills différents existent déjà à destination ; vérifier avant de relancer avec --force."
fi
