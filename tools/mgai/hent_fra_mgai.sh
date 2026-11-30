#!/bin/bash
# Henter skillsene fra skill-biblioteket på mgai.dk ned i plugins/ som kopi. mgai er kilden (30/11-2026):
# skills rettes via Claude og forbindelsen mgai, ikke her. Denne kopi er til backup og til Kenneths egne plugins.
#
#   tools/mgai/hent_fra_mgai.sh           viser, hvad der ville ændre sig
#   tools/mgai/hent_fra_mgai.sh --koer    henter og skriver i plugins/
#
# En skill lander i den mappe, hvor den ligger i forvejen (plugins/<plugin>/skills/<id>/). Nye skills lander i
# plugins/mgai/skills/<id>/. Skillmapper, som ikke findes på mgai længere, fjernes (git har historikken).
# Kun skills fra mgai berøres. Kenneths egne skills, der ikke ligger på mgai, står i LOKALE (navne, * er tilladt):
# dida-plan og casespil (for komplekst til de andre lærere, 30/11-2026). De bor kun her og på GitHub.
set -euo pipefail
cd "$(dirname "$0")/../.."
LOKALE="dida-plan casespil-*"
KOER=0; [ "${1:-}" = "--koer" ] && KOER=1
TMP=$(mktemp -d); trap 'rm -rf "$TMP"' EXIT

ssh -n -o BatchMode=yes outline 'cd /opt/outline && docker compose exec -T apps python3 -c "
import sys, io, tarfile
sys.path.insert(0, \"/app\")
from apps_kerne import lager
L = lager(); buf = io.BytesIO(); t = tarfile.open(fileobj=buf, mode=\"w:gz\")
for s in L.skills_liste():
    if not s[\"delt\"]:
        continue
    for sti, p in L.skill_manifest(s[\"id\"], s[\"version\"]).items():
        data = L.laes_blob(p[\"sha\"]); i = tarfile.TarInfo(s[\"id\"] + \"/\" + sti); i.size = len(data); t.addfile(i, io.BytesIO(data))
t.close(); sys.stdout.buffer.write(buf.getvalue())
"' > "$TMP/mgai.tgz"
mkdir "$TMP/mgai" && tar -xzf "$TMP/mgai.tgz" -C "$TMP/mgai"

aendret=0
for d in "$TMP"/mgai/*/; do
  id=$(basename "$d")
  mal=$(ls -d plugins/*/skills/"$id" 2>/dev/null | head -1 || true)
  [ -n "$mal" ] || mal="plugins/mgai/skills/$id"
  if [ -d "$mal" ] && diff -rq -x ".*" "$d" "$mal" >/dev/null 2>&1; then continue; fi
  echo "  hent $id -> $mal"; aendret=1
  if [ "$KOER" = 1 ]; then mkdir -p "$mal"; rsync -a --delete --exclude ".*" "$d" "$mal/"; fi
done
for mal in plugins/*/skills/*/; do
  id=$(basename "$mal")
  lokal=0; for m in $LOKALE; do case "$id" in $m) lokal=1 ;; esac; done
  [ "$lokal" = 1 ] && continue
  [ -d "$TMP/mgai/$id" ] && continue
  echo "  fjern $mal (findes ikke på mgai)"; aendret=1
  if [ "$KOER" = 1 ]; then rm -rf "$mal"; fi
done
[ "$aendret" = 1 ] || echo "  Alt er som på mgai."
[ "$KOER" = 1 ] && echo "Færdig. Se ændringerne med git status, og commit dem." || echo "Det var planen. Tilføj --koer for at hente."
