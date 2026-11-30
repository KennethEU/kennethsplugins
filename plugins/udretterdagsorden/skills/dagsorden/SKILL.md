---
name: dagsorden
titel: "Udretterdagsorden til gruppearbejde"
description: "Til alle fag. Udretterdagsordener til gruppearbejde i gymnasiet: selvkørende trin-for-trin-protokoller med de tre roller (pas-på-tur, pas-på-tid, pas-på-doc), individuel tænketid, pause og fælles produkt, leveret som JSON til dida.dk (elevernes telefoner) eller som Word-dokument. Giver også idésparring om struktur (samlet dagsorden, matrix/jigsaw, to runder, case med dilemma, model, repetition, peer-feedback), før dagsordenen laves, og svarer på, hvad en udretterdagsorden og rollerne er. Brug når læreren siger \"lav en dagsorden\", \"udretterdagsorden\", \"gruppedagsorden\", \"struktureret gruppearbejde\", \"gruppearbejde om [emne]\", \"dagsorden med roller og faser\", \"hjælp mig med at finde en struktur\", \"matrix eller jigsaw\", eller har råmateriale uden at vide, hvordan grupperne skal arbejde. Brug ikke til en hel lektion med drejebog (planlaegning), en enkelt CL-øvelse (cl), spørgsmål til en fagtekst (bloom) eller casespil."
eksempler:
  - "Lav en dagsorden til gruppearbejde om [dit emne] på [antal] minutter"
  - "Hjælp mig med at finde en struktur til gruppearbejdet om [dit emne]"
  - "Lav en matrix-dagsorden, hvor grupperne bliver eksperter i hver sin del af [dit emne]"
  - "Lav en dagsorden med en case og et dilemma om [dit emne]"
  - "Lav en dagsorden til peer-feedback på [opgavetype]"
  - "Lav en dagsorden ud fra denne tekst: [sæt din tekst ind]"
  - "Hvad er en udretterdagsorden, og hvordan virker rollerne?"
argument-hint: "[emne, fag, tid eller materiale]"
allowed-tools:
  - Read
  - Glob
  - Skill
  - Write
  - Bash(python3:*)
  - Bash(node:*)
  - Bash(npm:*)
---

# Udretterdagsorden

Én skill med en fil pr. opgave, fælles principper, et eksempel og scripts. Stierne nedenfor er relative til denne skills mappe.

1. Find opgaven i tabellen. Er det uklart, så vælg den, der passer bedst, og sig det i én linje.
2. Læs `regler/principper.md`. Den gælder for alle opgaver.
3. Læs opgavens fil, og følg den.

| Læreren vil have | Fil |
|---|---|
| En færdig dagsorden (ved, hvad grupperne skal) | `opgaver/lav.md` |
| Sparring om struktur først (har materiale eller en idé) | `opgaver/ide.md` |
| Svar på, hvad en udretterdagsorden eller rollerne er | `regler/principper.md` |

Eksemplet ligger i `eksempler/`. Scripts ligger i `scripts/`: `validate-dagsorden.py` tjekker JSON, og `generate-dagsorden.js` laver Word (kræver npm-pakken `docx`, se `scripts/package.json`). Ligger skillens mappe ikke på disken (fx når skillen kommer fra forbindelsen til mgai), så læs scriptet og `package.json`, gem dem uændret i en midlertidig mappe, og kør `npm install` dér, før du kører Word-scriptet.

Andre skills kaldes ved navn, fx `cl`, `bloom` eller `planlaegning` (lektion). Brug aldrig en sti ind i en anden skills mappe.
