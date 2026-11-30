---
name: blooket
titel: "Blooket-quiz"
eksempler:
  - "Lav en Blooket med 12 spørgsmål om markedsføring"
  - "Lav en quiz til Blooket ud fra disse slides"
  - "Ret min Blooket-CSV, importen fejler"
description: "Til alle fag. Laver Blooket-quizzer som importklar CSV-fil ud fra undervisningsmateriale, med bekræftelse af begreber og eksempelspørgsmål undervejs, og retter eksisterende Blooket-CSV'er efter Blookets importformat (svarmuligheder, tidsgrænser, placering af korrekte svar). Brug når læreren siger \"lav en Blooket\", \"quiz til Blooket\", \"multiple choice til import\", \"quizspørgsmål som csv\", uploader materiale og vil have en quiz, vil rette eller tilføje spørgsmål i en Blooket-CSV eller har problemer med importen. Brug ikke til arbejdsspørgsmål eller lektiespørgsmål efter Bloom (bloom), eksamensspørgsmål eller andre quizplatforme."
tags: [quiz, repetition]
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
