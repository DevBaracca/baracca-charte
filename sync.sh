#!/bin/bash
# ============================================================
# baracca-charte — synchronise la charte graphique vers tous les
# dépôts locaux des sites baracca.fr (dossier DEVELOPPEMENT).
#
#   ./sync.sh            -> copie charte.css / charte.js / images
#   ./sync.sh --dry-run  -> affiche ce qui serait copié
#
# Les fichiers existants écrasés sont sauvegardés en *.bak (une fois).
# Les CSS/JS spécifiques à chaque site (style.css, blog.css,
# cadastre.css, admin.css, progression.css, script.js...) ne sont
# JAMAIS touchés : la charte est déposée À CÔTÉ (charte.css,
# charte.js) et chargée AVANT dans le <head>.
# ============================================================
set -euo pipefail

CHARTE_DIR="$(cd "$(dirname "$0")" && pwd)"
DEV_DIR="$(dirname "$CHARTE_DIR")"
DRY=0
[ "${1:-}" = "--dry-run" ] && DRY=1

# Sites "classiques" (PHP, assets/ à la racine) -> charte dans assets/
SITES_CLASSIQUES="blog.baracca.fr cadastre.baracca.fr configurateur.baracca.fr dev.baracca.fr invest.baracca.fr"
# Sites app React (com, gestion) -> charte dans public/ (servie sans session)
SITES_APP="com.baracca.fr gestion.baracca.fr"

backup() { # sauvegarde l'ancien fichier avant écrasement (une seule fois)
  local f="$1"
  if [ -f "$f" ] && [ ! -f "$f.bak" ]; then
    [ "$DRY" = 1 ] && echo "  [dry] backup -> $f.bak" || cp "$f" "$f.bak"
  fi
}

copy() { # copy <src> <dst>
  local src="$1" dst="$2"
  if [ ! -f "$src" ]; then echo "  [!] source absente: $src"; return 0; fi
  if [ "$DRY" = 1 ]; then
    echo "  [dry] $src -> $dst"
  else
    backup "$dst"
    mkdir -p "$(dirname "$dst")"
    cp "$src" "$dst"
    echo "  OK  $dst"
  fi
}

echo "==> Charte : $CHARTE_DIR"
echo "==> Cible  : $DEV_DIR"

for site in $SITES_CLASSIQUES; do
  [ -d "$DEV_DIR/$site" ] || { echo "==> $site : absent, ignoré"; continue; }
  echo "==> $site (assets/)"
  copy "$CHARTE_DIR/charte.css" "$DEV_DIR/$site/assets/css/charte.css"
  copy "$CHARTE_DIR/charte.js"  "$DEV_DIR/$site/assets/js/charte.js"
  for img in "$CHARTE_DIR"/images/*.png; do
    copy "$img" "$DEV_DIR/$site/assets/images/$(basename "$img")"
  done
done

for site in $SITES_APP; do
  [ -d "$DEV_DIR/$site" ] || { echo "==> $site : absent, ignoré"; continue; }
  echo "==> $site (public/)"
  # La charte complète remplace l'ancienne charte.css allégée de public/
  copy "$CHARTE_DIR/charte.css" "$DEV_DIR/$site/public/charte.css"
  copy "$CHARTE_DIR/charte.js"  "$DEV_DIR/$site/assets/js/charte.js"
  for img in "$CHARTE_DIR"/images/*.png; do
    copy "$img" "$DEV_DIR/$site/public/$(basename "$img")"
  done
done

echo "==> Terminé."
[ "$DRY" = 0 ] && echo "    Astuce : chaque site charge charte.css/charte.js AVANT ses fichiers propres."
