#!/bin/bash
# Udgiver plugins to steder: GitHub (plugins) og skill-biblioteket på mgai.dk (én samling pr. plugin).
#
#   ./udgiv.sh "besked"     tjek, commit, push og opdater mgai.dk
#   ./udgiv.sh --kun-mgai   opdater kun mgai.dk (fx når GitHub allerede er opdateret)
#
# mgai-delen viser først en prøvekørsel og spørger, før noget ændres. Uændrede skills får ingen ny version.
set -e
cd "$(dirname "$0")"

echo "1. Tjekker plugins"
claude plugin validate . --strict >/dev/null && echo "   validate: OK"
python3 tjek_arbejdsgang.py | sed 's/^/   /'

if [ "$1" != "--kun-mgai" ]; then
  if [ -z "$1" ]; then
    echo 'Skriv en besked, fx: ./udgiv.sh "bloom 1.7.0: nyt trin"'; exit 1
  fi
  echo "2. GitHub"
  git add -A
  if git diff --cached --quiet; then
    echo "   ingen ændringer at committe"
  else
    git commit -q -m "$1" && echo "   commit: $1"
  fi
  git push -q && echo "   push: OK"
fi

echo "3. Skill-biblioteket på mgai.dk"
tools/mgai/udgiv_mgai.sh
