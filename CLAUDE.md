# kennethsplugins

Kenneths plugins til dansk gymnasieundervisning. Se README.md.

## Skills ligger to steder

Denne mappe er den eneste kilde. Skillene udgives både som plugins på GitHub og i skill-biblioteket på mgai.dk (én samling pr. plugin, Kenneth som ejer). Outline bruges ikke længere til skills (fjernet 29/11-2026).

- Efter hver ændring: kør `./udgiv.sh "besked"`, eller sig til Kenneth, at det skal køres. Push og ændringer på mgai.dk kræver hans ja.
- mgai-delen (`tools/mgai/udgiv_mgai.sh`) viser en prøvekørsel og spørger. Uændrede skills får ingen ny version. Plugin'et `vidensbase` springes over.
- Importen bruger `tools/skills_import.py` fra mgai-repoet (`~/Documents/mgai`) og ssh-aliaset `outline`.
