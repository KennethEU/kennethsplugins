#!/bin/bash
# Udgiver skills og samlinger (én samling pr. plugin) til skill-biblioteket på mgai.dk.
#
#   tools/mgai/udgiv_mgai.sh            prøvekørsel, spørger og sender så
#
# Hvordan: plugins/ pakkes (uden node_modules, .git, evals og tests) og lægges i /tmp på serveren sammen med
# importscriptet fra mgai-repoet. Importen kører på serveren mod sider (internt), med Kenneth som ejer.
# Uændrede skills springes over, så de ikke får en ny version. Alt i /tmp slettes bagefter.
# Kræver ssh-aliaset "outline" og mgai-repoet (MGAI_REPO, standard ~/Documents/mgai).
set -e
cd "$(dirname "$0")/../.."
MGAI_REPO="${MGAI_REPO:-$HOME/Documents/mgai}"
EJER="${MGAI_EJER:-km@marselisborg-gym.dk}"
SPRING="${MGAI_SPRING_OVER:-dida}"  # dida-plan er kun til Kenneth og udgives ikke på mgai.dk
[ -f "$MGAI_REPO/tools/skills_import.py" ] || { echo "Finder ikke $MGAI_REPO/tools/skills_import.py"; exit 1; }

TMP=$(mktemp -d)
trap 'rm -rf "$TMP"; ssh -n outline "rm -rf /tmp/mgai-udgiv" 2>/dev/null' EXIT
COPYFILE_DISABLE=1 tar --no-xattrs --exclude node_modules --exclude .git --exclude __pycache__ --exclude .DS_Store \
  --exclude evals --exclude tests -czf "$TMP/kp.tgz" plugins 2>/dev/null
# Koden i mgai hed server/sider før 30/11-2026 og hedder nu server/apps.
KODE=server/apps; [ -d "$MGAI_REPO/$KODE" ] || KODE=server/sider
(cd "$MGAI_REPO" && COPYFILE_DISABLE=1 tar --no-xattrs -czf "$TMP/imp.tgz" tools/skills_import.py $KODE/*.py 2>/dev/null)
scp -q "$TMP/kp.tgz" "$TMP/imp.tgz" outline:/tmp/
ssh -n outline 'rm -rf /tmp/mgai-udgiv && mkdir -p /tmp/mgai-udgiv/kp && cd /tmp/mgai-udgiv \
  && tar -xzf /tmp/imp.tgz 2>/dev/null && tar -xzf /tmp/kp.tgz -C kp 2>/dev/null && rm -f /tmp/imp.tgz /tmp/kp.tgz'

echo "   Prøvekørsel:"
ssh -n outline "cd /tmp/mgai-udgiv && python3 tools/skills_import.py kp --spring-over '$SPRING'" | grep -vE '^  - ' | sed 's/^/   /'
read -r -p "Send til skill-biblioteket på mgai.dk? [j/N] " svar
if [ "$svar" = "j" ] || [ "$svar" = "J" ]; then
  ssh -n outline "cd /tmp/mgai-udgiv && C=outline-apps-1 && { docker inspect \$C >/dev/null 2>&1 || C=outline-sider-1; } \
    && E=/opt/outline/apps.env && { [ -f \$E ] || E=/opt/outline/sider.env; } \
    && IP=\$(docker inspect -f '{{range .NetworkSettings.Networks}}{{.IPAddress}}{{end}}' \$C) \
    && (set -a; . \$E; set +a; python3 tools/skills_import.py kp --send --spring-over '$SPRING' \
        --url http://\$IP:8080 --intern-url http://\$IP:8081 --ejer '$EJER')" | grep -E 'OK |uændret|samling |FEJL|uændrede' | sed 's/^/   /'
else
  echo "   mgai.dk er ikke ændret."
fi
ssh -n outline 'rm -rf /tmp/mgai-udgiv'
