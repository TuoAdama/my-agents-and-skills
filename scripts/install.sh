#!/usr/bin/env bash
# Copie les skills produit de ce dépôt vers une destination choisie.
#
# Usage :
#   scripts/install.sh <destination> [--dry-run] [--force]
#
# Destinations :
#   hermes           -> ~/.hermes/skills/product
#   agents           -> ~/.agents/skills
#   /chemin/explicite -> ce chemin (créé si besoin)
#
# Options :
#   --dry-run   montre ce qui serait fait, sans rien écrire
#   --force     écrase un skill existant différent (sinon : signalé et passé)
#
# Un skill déjà présent et identique est passé sans bruit d'erreur.
# Un skill présent mais différent n'est jamais écrasé silencieusement.

set -euo pipefail

usage() {
    echo "Usage : $0 <hermes|agents|/chemin/destination> [--dry-run] [--force]" >&2
    exit 2
}

DEST_ARG=""
DRY_RUN=0
FORCE=0
for arg in "$@"; do
    case "$arg" in
        --dry-run) DRY_RUN=1 ;;
        --force)   FORCE=1 ;;
        -*)        echo "Option inconnue : $arg" >&2; usage ;;
        *)
            if [ -n "$DEST_ARG" ]; then
                echo "Destination en trop : $arg" >&2; usage
            fi
            DEST_ARG="$arg"
            ;;
    esac
done
[ -n "$DEST_ARG" ] || usage

case "$DEST_ARG" in
    hermes) DEST="$HOME/.hermes/skills/product" ;;
    agents) DEST="$HOME/.agents/skills" ;;
    *)      DEST="$DEST_ARG" ;;
esac

# Garde-fous : ne jamais installer à la racine ou directement dans $HOME.
case "$DEST" in
    ""|"/"|"$HOME"|"$HOME/")
        echo "Destination refusée (trop large) : '$DEST'" >&2
        exit 2
        ;;
esac

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SRC_DIR="$SCRIPT_DIR/../skills/product"
if [ ! -d "$SRC_DIR" ]; then
    echo "Source introuvable : $SRC_DIR" >&2
    exit 1
fi

echo "Source      : $SRC_DIR"
echo "Destination : $DEST"
[ "$DRY_RUN" -eq 1 ] && echo "Mode        : dry-run (aucune écriture)"
echo

if [ "$DRY_RUN" -eq 0 ]; then
    mkdir -p "$DEST"
fi

installed=0
skipped_identical=0
skipped_different=0

for skill_path in "$SRC_DIR"/*/; do
    [ -d "$skill_path" ] || continue
    name="$(basename "$skill_path")"
    target="$DEST/$name"

    if [ -e "$target" ]; then
        if diff -rq "$skill_path" "$target" >/dev/null 2>&1; then
            echo "identique, passé : $name"
            skipped_identical=$((skipped_identical + 1))
            continue
        fi
        if [ "$FORCE" -eq 0 ]; then
            echo "DIFFÉRENT, passé (relancer avec --force pour écraser) : $name"
            skipped_different=$((skipped_different + 1))
            continue
        fi
        if [ "$DRY_RUN" -eq 1 ]; then
            echo "[dry-run] écraserait (différent, --force) : $name -> $target"
        else
            rm -rf "$target"
            cp -R "$skill_path" "$target"
            echo "écrasé (--force) : $name -> $target"
        fi
        installed=$((installed + 1))
        continue
    fi

    if [ "$DRY_RUN" -eq 1 ]; then
        echo "[dry-run] copierait : $name -> $target"
    else
        cp -R "$skill_path" "$target"
        echo "copié : $name -> $target"
    fi
    installed=$((installed + 1))
done

echo
echo "Résumé : $installed à installer/installé(s), $skipped_identical identique(s) passé(s), $skipped_different différent(s) passé(s)."
if [ "$skipped_different" -gt 0 ]; then
    echo "Attention : des skills différents existent déjà à destination ; vérifier avant de relancer avec --force."
fi
