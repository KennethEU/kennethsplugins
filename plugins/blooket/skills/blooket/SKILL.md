---
name: blooket
titel: "Blooket-quiz"
description: "Til alle fag. Laver Blooket-quizzer som importklar CSV-fil ud fra undervisningsmateriale, med bekræftelse af begreber og eksempelspørgsmål undervejs, og retter eksisterende Blooket-CSV'er efter Blookets importformat (svarmuligheder, tidsgrænser, placering af korrekte svar). Brug når læreren siger \"lav en Blooket\", \"quiz til Blooket\", \"multiple choice til import\", \"quizspørgsmål som csv\", uploader materiale og vil have en quiz, vil rette eller tilføje spørgsmål i en Blooket-CSV eller har problemer med importen. Brug ikke til arbejdsspørgsmål eller lektiespørgsmål efter Bloom (bloom), eksamensspørgsmål eller andre quizplatforme."
eksempler:
  - "Lav en Blooket med [antal] spørgsmål om [dit emne]"
  - "Lav en quiz til Blooket ud fra [dine slides eller din tekst, sæt dem ind]"
  - "Lav 20 Blooket-spørgsmål til repetition af [forløb] før prøven"
  - "Lav en Blooket om begreberne i [kapitel eller tekst] med 20 sekunder pr. spørgsmål"
  - "Tilføj fem sværere spørgsmål til min Blooket: [sæt CSV-filen ind]"
  - "Ret min Blooket-CSV, importen fejler: [sæt filen ind]"
argument-hint: "[emne eller materiale]"
allowed-tools:
  - Read
  - Glob
  - Bash
  - Write
---

# Blooket

Én skill med en opgave, fælles formatregler og et script. Stierne nedenfor er relative til denne skills mappe.

| Læreren vil | Læs |
|---|---|
| Have en ny quiz | `opgaver/lav-quiz.md` (den læser selv formatreglerne) |
| Rette, udvide eller importere en eksisterende Blooket-CSV | `regler/quizformat.md`, afsnittet "Ret en eksisterende Blooket-CSV" |

**Scriptet** `scripts/generate_csv.py` laver den importklare CSV. Ligger skillens mappe ikke på disken (fx når skillen kommer fra forbindelsen til mgai), så læs scriptet og gem det uændret i en midlertidig mappe, før du kører det.

**Input:** $ARGUMENTS
