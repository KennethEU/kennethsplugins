#!/bin/bash
# Udgiver plugins til GitHub. Skillsene fra skill-biblioteket på mgai.dk hentes først ned som kopi:
# mgai er kilden (30/11-2026), så de rettes via Claude og forbindelsen mgai, ikke her.
#
#   ./udgiv.sh "besked"     hent fra mgai, tjek, commit og push
set -e
cd "$(dirname "$0")"
if [ -z "$1" ]; then
  echo 'Skriv en besked, fx: ./udgiv.sh "nyt fra mgai"'; exit 1
fi

echo "1. Henter skills fra mgai.dk"
tools/mgai/hent_fra_mgai.sh --koer | sed 's/^/   /'

echo "2. Tjekker plugins"
claude plugin validate . --strict >/dev/null && echo "   validate: OK"
python3 tjek_arbejdsgang.py | sed 's/^/   /'

echo "3. GitHub"
git add -A
if git diff --cached --quiet; then
  echo "   ingen ændringer at committe"
else
  git commit -q -m "$1" && echo "   commit: $1"
fi
git push -q && echo "   push: OK"
