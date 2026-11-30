---
name: casespil-laererguide
titel: "Casespil: lærerguide"
description: "Til alle fag. Producerer lærerguiden til et casespil (også kaldet rollespil) som Word-dokument med alle obligatoriske sektioner (ramme, faseovergange, injects, RAS-debriefing, forberedelsestjekliste). Brug ved lærerguide, facilitatorguide, lærervejledning, facilitering, debriefing-spørgsmål og når læreren spørger hvad vedkommende skal sige eller gøre undervejs, fx \"hvad siger jeg når vi skifter fase\" eller \"hvordan faciliterer jeg forhandlingen\". Brug ikke til cheatsheets med modelsvar (casespil-cheatsheet) eller til rollekort."
eksempler:
  - "Lav lærerguiden til [casespillet]"
  - "Hvad siger jeg, når vi skifter fase i [casespillet]?"
  - "Lav debriefing-spørgsmål til [casespillet]"
  - "Lav en forberedelsestjekliste til dagen med [casespillet]"
allowed-tools:
  - Read
  - Glob
  - Bash
  - Write
---

# Lærerguide-generering

**Projektregler:** `casespil-projektregler` gælder altid og går forud, hvor den er uenig med denne skill.

Denne skill sikrer at alle obligatoriske sektioner kommer med i lærerguiden. Brug `casespil-rollekort`-skillen for selve docx-produktionen.

**Guiden er også en datakilde.** Lærerguiden vises i lærerassistenten (`casespil-digitale-tillaeg`) som sektioner med titel og korte afsnit. Hold derfor sektionstitlerne faste (de 11 herunder), skriv ét afsnit pr. tanke, giv indhold, der står i en tabel, også en tekstversion, og skriv fasenavne og numre præcis som i casespillets datasæt og i rådgiverne.

## Fase 0: Saml kontekst (automatisk — FØR alt andet)

1. Læs CLAUDE.md for at forstå lærerens fag og hold
2. Scan projektmappen for eksisterende rollekort og casespilsdesign — lærerguiden SKAL matche rollekortene
3. Læs `casespil-designprincipper`-skillen for at sikre, at debriefing og facilitering følger spillets designvalg
4. Identificér faget og fagets fagbegreber — de skal bruges i debriefing-sektionen

Skriv lærerguiden efter, at rollekortene er færdige. Ellers passer faseovergange, tal og krydsreferencer ikke, og guiden skal skrives om.

---

## Obligatoriske sektioner (udelad ALDRIG nogen)

### 1. Oversigt
- Fag, niveau, varighed, klassestørrelse
- Læringsmål (konkrete, målbare)

### 2. Differentiering (inkl. observatøropgave)
- Normalversionen er standard. Hvis der også findes støtte- og/eller stærkversion: tabel over versionerne, råd til diskret uddeling og "bland versioner INDEN FOR gruppen, giv aldrig alle støttekort til én gruppe"
- Hvis der kun er en normalversion: skriv det kort som et bevidst valg. Nævn evt., at en AI-rådgiver pr. rolle kan være støtte til de svageste elever
- Observatørrolle som differentiering: en elev kan få en analytisk observatøropgave med fokus på argumenter, alliancer og stemmer ved et bord og bidrage til opsamlingen
- Undgå belærende afsnit om "tryghed" eller "psykologisk tryghed" — danske gymnasielærere kender udmærket deres klasserum og behøver ikke amerikanske formaninger om respektfuld tone eller personangreb

### 3. Roller og stemmefordeling
Tabel med: Rolle | Organisation | Stemmer | Særlig beføjelse

**Fordeling ved forskellige elevtal.** Skriv reglen for skæve elevtal ned, så læreren ikke skal finde på den undervejs, og så lærerassistentens gruppeberegner siger det samme som guiden (én kilde):
- Borde med ens roller: antal elever pr. bord (summen af elever på roller er altid klassens elevtal, også ved 4 til 60 elever), hvilke roller der dubleres, når bordet er større end antallet af roller (to elever deler kortet og afgiver ét fælles svar uden at ændre stemmetallet), og hvad der sker ved små borde under 5 elever: eleverne tildeles én rolle hver efter en fast prioritet (skriv rækkefølgen), de ubesatte roller deles af en naborolle, og de får alligevel et fysisk rollekort, så alle bordets stemmer er repræsenteret i forhandlingen og afstemningen (kort = `max(elever, 1)` for stemmende roller)
- Bestyrelse og projektteams: bestyrelsens størrelse og i hvilken rækkefølge projektteamene får de ekstra elever, når resten ikke går op (differentieringsreglen)
- Mindste elevtal: under det anbefales en miniversion (`casespil-miniversion`) i stedet for en plan

### 4. Forberedelse (lærer)
Tjekliste med:
- [ ] Print med sideintervaller (fra `sideintervaller.json`, bygget sammen med pakken): fx "Intro og bilag: side 1 til 4 (enkeltsidet), rollekort: side 5 til 10 (dobbeltsidet), beslutningsskema: side 11". Dobbeltsidet print af hele elevpakken parrer kun rollekortene rigtigt, hvis printeren får intervallerne at vide eller rollekortene starter på en ulige side
- [ ] Kun hvis spillet har en lærerassistent: åbn den med dit personlige adgangslink fra din skolemail (et 1-klik link, gyldigt i 7 dage, indtil datoen i mailen). Er det udløbet, bestiller du et nyt på siden med samme mailadresse. Hent materialerne som ZIP inde i cockpittet. Videresend ikke linket, og læg ikke materialerne på en fælles side, eleverne kan se
- [ ] Print kun denne ene lærerpakke til eget brug: `Laererpakke_[Spil]_Samlet.docx` (lærerguide og cheatsheet i ét hæfte)
- [ ] Print elevintroduktion (1 pr. elev)
- [ ] Print rollekort (de versioner, der er lavet). Tæl dem ud fra gruppeplanen: ét kort pr. elev på rollen plus ét til hvert bord, hvor rollen er slået sammen med en anden
- [ ] Vælg elevpakke og skriv tallene. Har spillet ingen AI-rådgiver, findes kun pakken Uden AI, og punktet nævner kun den. Ellers vælges mellem `Elevpakke_[Spil]_Uden_AI.docx` (alt på papir, ingen koder eller AI, til skærmfrie lektioner) og `Elevpakke_[Spil]_Med_AI.docx` (samme indhold med rådgiverkoden på rollekortene, til elever der sparrer med AI på mobilen). Print kun den ene, og bland dem ikke. Rollekortene er dobbeltsidede (forside og bagside), så print dem tosidet. Angiv, hvad der ikke må ligge hos eleverne (fx fortrolige bilag og lærersæt)
- [ ] Stil lokalet op
- [ ] Test evt. digitalt værktøj
- [ ] Elevintroduktion uddeles FØR rollekort

### 5. Tidsplan (som udgangspunkt uden minuttal)
"Du styrer selv tempoet. Skemaet viser rækkefølge og relativ vægtning."

| Fase | Aktivitet | Lærers rolle |
|------|-----------|-------------|
| Intro | Præsentér scenarie | Facilitator |
| Fase 1 | Forberedelse | Cirkulér |
| Fase 2, runde 1 | Åbningsstatements | Tidstager |
| Fase 2, runde 2 | Fri forhandling | Observér |
| Fase 2, runde 3 | Forslag + afstemning | Hold styr |
| Fase 3 | Debriefing (RAS) | Facilitator |
| Afslutning | Exit-ticket | Uddel |

Fasenavne og numre tages fra casespillets datasæt og står ens i guiden, elevintroduktionen, rollekortene og rådgiverne.

### 6. Faseovergangssignaler
Konkrete sætninger med **fed** og *kursiv* til HVER overgang:
- Intro → Fase 1: "I har nu fået jeres rollekort..."
- Fase 1 → Fase 2: "Forberedelsen er slut. Nu går vi ind i [scenarienavn]..."
- Runde → Runde: "[Ordstyrer], forhandlingstiden er udløbet..."
- Fase 2 → Fase 3: "Forhandlingen er slut. Nu går vi i gang med debriefingen..."

### 7. Faciliterings-indikatorer

**Godt flow (lad det være!):**
- Elever taler højlydt i karakter
- Der grines og gestikuleres
- Elever forhandler i krogene

**Dårligt flow (intervener!):**
- Elever kigger på telefonen
- Ingen opsøger andre grupper
- For hurtig konsensus

**Interventioner uden at bryde flow:**
- Brug rollens navn, ikke elevens
- Stil åbne spørgsmål
- Aktivér stille grupper direkte

### 8. Inject drama (2-3 stk., brug HØJST ét)
Et inject må ikke ændre reglerne, åbne et hul eller ændre pakkens beregning. Det er en analyse- og begrundelsesopgave ("Hvordan ændrer den nye oplysning jeres begrundelse?"), ikke en ny regel.

**Eksempelpakker i guiden:** beregnes af spilmotoren efter alle konsekvenser (ikke i hånden), mærkes som udgangspunkter efter første forhandling, og får en mandatkontrol i tre kategorier: hvilke røde linjer pakken bryder (bindende), hvilke forhandlingsønsker den opfylder, og hvilke fortrolige indrømmelser den kræver. Formuleringer om effekter er betingede ("kan give", "kan føre til"), aldrig "giver".

| Type | Indhold | Hvornår |
|------|---------|---------|
| Nye data | "Ny rapport viser..." | Energien daler |
| Budgetpres | "Beregninger viser at..." | Konsensus for hurtigt |
| Eksternt deadline | "EU/regeringen kræver at..." | Manglende urgency |

### 9. Debriefing (RAS-modellen)

**R = Reaktion** (kort, formål: lade følelser komme ud)
- "Hvordan føltes det at spille jeres rolle?"
- "Hvad overraskede jer?"
- Rollespecifikke spørgsmål (wildcard, blokerer, kompromis, ordstyrer)

**A = Analyse** (lang, formål: koble oplevelse til fagbegreber)
- Advocacy-inquiry teknik: "Jeg lagde mærke til at... Hvordan skete det?"
- Magt, alliancer, argumentation
- Skriv nøgleord på tavlen

**Overgangssætning:** "OK. Nu har vi analyseret, hvad der skete. Men hvad med den virkelige verden?"

**S = Sammenfatning** (medium, formål: transfer til virkelighed)
- Teori-kobling: "Hvordan relaterer dette til [begreb]?"
- Virkelighedstransfer: "Hvor ser I denne dynamik i virkeligheden?"
- Meta-læring: "I har nu OPLEVET på egen krop at..."

### 10. Typiske problemer og løsninger
| Problem | Tegn | Løsning |
|---------|------|---------|
| Elever forstår ikke reglerne | Spørger konstant | Bedre intro, visuel guide |
| Én gruppe dominerer | Andre er passive | Giv ordet til de passive roller, og spørg, hvem der mangler for et flertal. Ændr ikke stemmevægte under spillet |
| Deadlock | Ingen kan blive enige | Aktivér kompromisrollen, hvis spillet har en, og mind om, hvad der sker uden flertal. Ændr ikke flertalskravet under spillet |
| For personligt | Elev virker ked | Stop, adressér, genopbyg |
| Skæve elevtal | Nogle borde har færre elever end roller, eller en rolle har to elever | Følg fordelingsreglen i sektion 3: dublér de store roller, og ved små borde får eleverne én rolle hver efter prioritet, mens ubesatte roller deles af en nabo og har deres eget kort |

### 11. Variationer
Beskriv mindst 2 variationer af casespillet:
- **Kort version:** Hvilke faser/roller kan skæres væk og stadig bevare kernekonflikt?
- **Lang version:** Hvad kan tilføjes for at uddybe (ekstra runder, flere roller, bilag)?
- **Alternativt scenarie:** Kan samme casespilsstruktur bruges med et andet emne i faget?

Variationerne hjælper læreren med at tilpasse casespillet til forskellige holdstørrelser og tidsrammer.

---

## Completion Status

Afslut ALTID med én af:

- **DONE** — Lærerguide genereret med alle 11 obligatoriske sektioner
- **DONE_WITH_CONCERNS** — Guide leveret, men med mangler (fx: inject drama-kort mangler fordi scenariet er for kort, eller debriefing er generisk)
- **BLOCKED** — Kan ikke generere guide (fx: rollekort er ikke færdige endnu, designprincipper-skill ikke tilgængelig)
- **NEEDS_CONTEXT** — Mangler information (fx: "Hvor lang tid har du til casespillet?")
