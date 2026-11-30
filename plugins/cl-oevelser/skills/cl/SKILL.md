---
name: cl
titel: "CL-øvelser"
description: "Til alle fag. CL-øvelser (Cooperative Learning) til gymnasiet ud fra SPIL-principperne: find og tilpas en øvelse fra kataloget med SPIL-tjek, trin og fagligt eksempel, udvikl en ny øvelse eller gør lærerens eget gruppearbejde til CL, og kombinér flere øvelser til et modul eller forløb. Svarer også på, hvad SPIL betyder, og om noget er CL. Brug når læreren siger \"CL-øvelse\", \"cooperative learning\", \"giv mig en idé til en øvelse\", \"øvelse til lektieopsamling\", \"variation af gruppearbejde\", \"lav en ny CL-øvelse\", \"kan du gøre mit gruppearbejde til CL\", \"kombinér CL-øvelser\", \"et CL-forløb\", eller nævner en øvelse som Svar-bazar, Mix og match, Møde på midten, Kuvertleg, Fishbowl, Ekspertgrupper, Quiz og byt eller Struktureret kontrovers. Brug ikke til en hel lektion med drejebog (planlaegning), spørgsmål til en fagtekst (bloom), en gruppearbejdsprotokol med roller og faser (dagsorden) eller casespil."
eksempler:
  - "Giv mig en CL-øvelse til lektieopsamling på [dit emne eller din tekst]"
  - "Gør mit gruppearbejde til CL: [beskriv eller sæt opgaven ind]"
  - "Kombinér CL-øvelser til et modul om [dit emne]"
  - "Hvilken CL-øvelse passer til at repetere begreberne [dine begreber]?"
  - "Giv mig en CL-øvelse på 10 minutter til starten af timen om [dit emne]"
  - "Lav en ny CL-øvelse, hvor eleverne diskuterer et dilemma om [dit emne]"
  - "Lav en Svar-bazar med fire spørgsmål om [din tekst eller dit emne]"
  - "Er [øvelsens navn] CL? Tjek den mod SPIL"
argument-hint: "[emne, formål, klasse og tid]"
allowed-tools:
  - Read
  - Glob
  - Skill
  - Write
---

# CL-øvelser

Én skill med en fil pr. opgave og fælles principper. Stierne nedenfor er relative til denne skills mappe.

1. Find opgaven i tabellen. Er det uklart, så vælg den, der passer bedst, og sig det i én linje.
2. Læs `regler/principper.md`. Den gælder for alle opgaver.
3. Læs opgavens fil, og følg den. Øvelseskataloget står i `regler/oevelsesbank.md`.

| Læreren vil have | Fil |
|---|---|
| En øvelse fra kataloget, tilpasset en situation | `opgaver/find-oevelse.md` |
| En ny øvelse, eller sit eget gruppearbejde lavet om til CL | `opgaver/ny-oevelse.md` |
| Flere øvelser kombineret til et modul eller forløb | `opgaver/forloeb.md` |
| Svar på, hvad SPIL betyder, eller om noget er CL | `regler/principper.md` |

Andre skills kaldes ved navn, fx `bloom`, `dagsorden` eller `planlaegning` (lektion). Brug aldrig en sti ind i en anden skills mappe.
