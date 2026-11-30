---
name: bloom
titel: "Bloom: spørgsmål til tekster"
description: "Til alle fag. Spørgsmål til fagtekster i gymnasiet efter Blooms reviderede taksonomi: 3 lektiespørgsmål til lektietjek, et fuldt sæt arbejdsspørgsmål i progression (med taxonomy table på opfordring), kreative skabe-opgaver på niveau 6, vurdering og forbedring af lærerens egne spørgsmål og planlægning af en tre-faset time om en tekst. Brug når læreren siger \"lektiespørgsmål\", \"lektietjek\", \"lav arbejdsspørgsmål\", \"arbejdsspørgsmål til timen\", \"spørgsmål til denne tekst\", \"Bloom\", \"skabe-spørgsmål\", \"vurdér mine spørgsmål\", \"planlæg en time\" eller \"klasseflow\" ud fra en fagtekst, eller indsætter en tekst og vil have spørgsmål. Brug ikke til quizzer (blooket), casespil eller rollespil, gruppedagsordener (dagsorden), eksamenssæt eller rettelse af elevbesvarelser."
eksempler:
  - "Lav tre lektiespørgsmål til denne tekst"
  - "Lav arbejdsspørgsmål til timen ud fra denne artikel"
  - "Lav et fuldt sæt arbejdsspørgsmål i progression med taxonomy table"
  - "Lav to skabe-opgaver til teksten, hvor eleverne laver noget nyt"
  - "Vurdér mine arbejdsspørgsmål, og gør dem bedre"
  - "Hvorfor må jeg ikke bruge verbet forstå i et arbejdsspørgsmål?"
  - "Planlæg en time på 90 minutter om teksten"
  - "Lav lektiespørgsmål til en 1.g-klasse, der har svært ved teksten"
argument-hint: "[fagtekst, emne eller spørgsmål]"
allowed-tools:
  - Read
  - Glob
  - Grep
  - Write
  - Skill
---

# Bloom: spørgsmål til fagtekster

Én skill med en fil pr. opgave og fælles regler. Stierne nedenfor er relative til denne skills mappe.

## Sådan bruges skillen

1. Find opgaven i tabellen. Er det uklart, så vælg den, der passer bedst, og sig det i én linje.
2. Læs `regler/regler.md`, mindst afsnittet "Arbejdsgang". Det gælder for alle opgaver.
3. Læs opgavens fil, og følg den.

| Læreren vil have | Fil |
|---|---|
| 3 overkommelige lektiespørgsmål til lektietjek | `opgaver/lektiespoergsmaal.md` |
| Et sæt arbejdsspørgsmål til en tekst | `opgaver/spoergsmaal-til-tekst.md` |
| Kreative skabe-opgaver (niveau 6) | `opgaver/skabe-opgaver.md` |
| Vurdering eller forbedring af egne spørgsmål | `opgaver/vurder-spoergsmaal.md` |
| En tre-faset time om en tekst | `opgaver/planlaeg-time.md` |
| Svar på, hvad Bloom siger, eller hvorfor et verbum er forbudt | `regler/regler.md` |

Referencerne `regler/bloom-verber.md`, `regler/forbudte-formuleringer.md` og `regler/taxonomy-table-template.md` læses, når opgavens fil siger det.

Andre skills kaldes ved navn, fx `cl`, `dagsorden` eller `planlaegning` (lektion). Brug aldrig en sti ind i en anden skills mappe.
