---
name: planlaegning
titel: "Planlægning af forløb og lektioner"
description: "Til alle fag. Planlægning af undervisning i gymnasiet ud fra didaktik og klasseledelse: forløb og modulrækker (mål og læreplan, progression, arbejdsformer, evaluering, AI-tjek, forløbet gemt lokalt), en enkelt lektion eller et modul, hvor alle elever deltager (hook, aktivering, drejebog, replikker, køreplan og elevark), og vurdering af lærerens egen lektions- eller modulplan med deltagelseskort. Svarer også på, hvad didaktikken eller forskningen siger, fx om cold calling, skærme eller progression. Brug når læreren siger \"planlæg et forløb\", \"modulrække\", \"næste modul\", \"planlæg en lektion\", \"planlæg et modul om\", \"få alle med\", \"eleverne er passive\", \"klasseledelse\", \"vurdér min lektionsplan\" eller \"er min time for lærerstyret\". Sender delene videre: spørgsmål til bloom, CL-øvelser til cl, gruppearbejde til dagsorden og quizzer til blooket. Brug ikke til undervisningsbeskrivelsen i Lectio (undervisningsbeskrivelse) eller casespil."
eksempler:
  - "Planlæg et forløb om [dit emne] i [klasse og fag]"
  - "Planlæg et modul på [antal] minutter om [dit emne], hvor alle er med"
  - "Planlæg næste modul i forløbet om [dit emne]"
  - "Vurdér min lektionsplan: [sæt din plan ind]"
  - "Er min time for lærerstyret? [sæt din plan ind]"
  - "Eleverne i [klasse] er passive i timerne. Hvad kan jeg gøre?"
  - "Lav en køreplan og et elevark til modulet om [dit emne]"
  - "Hvad siger forskningen om cold calling?"
argument-hint: "[fag, niveau, emne, tid eller en plan]"
allowed-tools:
  - Read
  - Glob
  - Skill
  - Write
  - Edit
  - WebFetch
  - Bash(curl:*)
  - Bash(mkdir:*)
  - Bash(pdftotext:*)
---

# Planlægning: forløb, lektion og vurdering

Én skill for didaktik og klasseledelse. Stierne nedenfor er relative til denne skills mappe.

1. Find opgaven i tabellen. Er det uklart, så vælg den, der passer bedst, og sig det i én linje.
2. Læs opgavens fil, og følg den. Den siger, hvilke principper og referencer der skal læses.

| Læreren vil have | Fil |
|---|---|
| Et forløb, en modulrække eller næste modul i et forløb | `opgaver/forloeb.md` |
| En lektion eller et modul, hvor alle deltager | `opgaver/lektion.md` |
| Sin egen lektions- eller modulplan vurderet | `opgaver/vurder-plan.md` |
| Svar på, hvad didaktikken siger | `regler/didaktik.md` |
| Svar på, hvad forskningen siger om klasseledelse | `regler/klasseledelse.md` og `regler/evidens.md` |

Principperne står i `regler/didaktik.md` og `regler/klasseledelse.md`. Referencerne ligger i `regler/` (fx `evidens.md`, `ai-og-friktion.md`, `laereplaner.md`, `forloebsmappe.md`) og fagdidaktikken i `regler/fag/`.

Delene laves af andre skills, som kaldes ved navn: `bloom` (spørgsmål og en tre-faset time om en tekst), `cl` (CL-øvelser), `dagsorden` (gruppearbejde, der kører selv), `blooket` (quiz) og `undervisningsbeskrivelse`. Brug aldrig en sti ind i en anden skills mappe.
