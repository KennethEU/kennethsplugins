---
name: casespil-digitale-tillaeg
titel: "Casespil: digitale tillæg"
description: "Til alle fag. Designregler og teknisk reference til digitale tilføjelser til et casespil (også kaldet rollespil): AI-rådgiver pr. rolle, budget- og beslutningsværktøj med resultatkoder, sammenligning på storskærm, krypteret lærerpakke, lærerassistent (cockpit med gruppeberegner, printliste og AI-sparring), facit-beregner, lærershow, forside og casespilsside (hub) med indlejret spilintro (animation med voiceover og undertekster), video og billedprompter. Brug når et casespil eller rollespil skal have digitale værktøjer, efter at papirmaterialerne er godkendt. Bygger på Fjord Outdoor (erhvervsøkonomi) og Kommunalbudget (samfundsfag). Brug ikke til casespil eller rollespil uden digitale dele eller til almindelige websider og apps."
eksempler:
  - "Tilføj en AI-rådgiver til [casespillet]"
  - "Lav et budgetværktøj til [casespillet]"
  - "Lav en side, der sammenligner gruppernes resultater i [casespillet] på storskærm"
  - "Lav en spilintro med animation til [casespillet]"
---

# Digitale tilføjelser til casespil

**Projektregler:** `casespil-projektregler` gælder altid og går forud, hvor den er uenig med denne skill.

**Én spilfil:** Miniside, `spildata.js`, lærerbundt, storskærm og AI-prompter henter alle tekster og regler fra spillets spilfil (`produktion/spil.cjs`), også storskærmens statustekster. Krav, som storskærmen og facit regner med, er data i spilfilen. Se `casespil-projektregler`, Tillæg til produktion punkt 6.

Denne skill kommer EFTER casespillets design og papirmaterialer er færdige (rollekort, elevintroduktion, bilag). Den styrer, hvordan de digitale dele bygges, så de passer sammen og ikke afslører noget, eleverne ikke må se.

**Teknisk reference:** Før du bygger noget, læs `references/teknik.md`. Den indeholder de mønstre, der er afprøvet i to forskellige spil: filstruktur og fælles datasæt, kryptering og koder, proxy til modelkald, prompt-opbygning, session og spørgsmålstæller, rådgiverens grænseflade på computer og mobil, budgetværktøj, resultatkoder, sammenligning, krypteret lærerpakke, billeder og video, spilintroens opbygning og synkronisering, voiceover, grafisk stil og kontrast, mobil og Safari, automatiserede tests og sikkerhed. Spar tid ved at genbruge mønstrene i stedet for at opfinde dem igen.

## Vælg spiltype først

Fjord Outdoor (erhvervsøkonomi) og Kommunalbudget (samfundsfag) er to forskellige slags casespil. Tag det, der passer, og drop resten.

| | Virksomhedscase (Fjord Outdoor) | Samfundsfaglig forhandlingscase (Kommunalbudget) |
|---|---|---|
| Forside | Virksomhedens webside som den er før investeringen | Spillets egen forside med roller og stemmetal, spillets faser og den faglige ramme for læreren |
| Elevværktøjer | AI-rådgiver, pitch-fane | AI-rådgiver, budgetværktøj, resultatkode |
| Beslutning | Bestyrelsen vælger, læreren indtaster beløb i facit-beregneren | Bordene fører selv planen i budgetværktøjet og afleverer en resultatkode |
| Lærerværktøjer | Facit-beregner (tilfældighed), lærershow, lærerassistent | Sammenligning af bordene på storskærm, krypteret lærerpakke, lærerassistent |
| Stil | Virksomhedens verden (outdoor, fjord, rå materialer) | Fagets verden (offentlig forvaltning, redaktionel stil) |

**Rækkefølge:** (1) Fælles datasæt og skjult-information-liste. (2) Forside og medier. (3) Casespilsside (hub) og spilintro (efter forsiden, fordi de bruger dens billeder og stil). (4) AI-rådgiver. (5) Budgetværktøj, resultatkode og sammenligning, eller facit-beregner og lærershow, alt efter spiltype. (6) Lærerpakke og lærerassistent. (7) Automatiserede tests og test på en rigtig telefon. (8) Kør `casespil-konsistenstjek`, som også dækker digitale dele og beregner-tjek.

**Relaterede skills:** `casespil-designprincipper` (hvad må eleverne vide, hvornår), `casespil-projektregler` (beregner-tjek, begrænsningsregel, fælles kilde), `casespil-konsistenstjek` (kvalitetssikring), `casespil-sprogtjek` (alle tekster i værktøjerne).

## Grundregler

1. **Én kilde til tallene.** Alle tal (markedsdata, grænser, sandsynligheder, straf, budget, antal stemmer og flertalskrav) og alle roller med titel, stemmetal og beføjelse står i ét sæt og kopieres derfra til: bilag, casekort i rådgiveren, budgetværktøj, facit-beregneren, showet, spilintroen og casespilssiden. Efter hver ændring tjekkes alle steder. Offentlige data (regler, initiativer, faser, roller uden hemmeligheder) ligger ukrypteret i ét datasæt, og hemmeligheder (rollekort, lærerpakke) ligger krypteret hver for sig.
2. **Skjult information bliver skjult.** Det, der kun står på ét rollekort, og resultatet af valgene (hvad pengene gav) må ikke stå i noget, der er offentligt eller fælles: websiden, casespilssiden, casekortet, spilintroen, showets scener før afsløringen, billedtekster.
3. **Backup før hver ændring.** Gem den gamle fil i en arkivmappe med et sigende navn (fx `_arkiv/..._foer_<ændring>.html`). Slet aldrig. Det gælder også ved gennemgang og små rettelser, ikke kun ved nybyggeri. I Fjord Outdoor blev filer ændret uden backup.
4. **Test før du siger det er færdigt.** Åbn siden i en browser, tjek computer (ca. 1300 px) og mobil (ca. 390 px og 320 px), ingen vandret scroll, ingen JavaScript-fejl. Se billedet, ikke kun koden. Lav en automatisk test, der kan køres igen efter hver ændring (afsnit 21 i `references/teknik.md`). Safari på iPhone opfører sig anderledes end Chrome: bed læreren åbne siden på en rigtig telefon, før den kaldes færdig (afsnit 14).
5. **Sproget følger materialerne.** Dansk og ingen tankestreger. Minuttal og faste sætninger kun, hvis spillet har valgt dem.
6. **Samme faser overalt.** Webside, rådgiver og lærerguidens faseoversigt bruger kun de spilfaser, hvor eleverne agerer og har brug for sparring (Fjord Outdoor: 1 Forberedelse, 2 Pitches, 3 Korridorforhandlinger, 4 Bestyrelsesmødet. Kommunalbudget: 1 Interessegrupper, 2 Byrådsforhandling, 3 Beslutning og afstemning). Introduktion og debriefing er ikke rådgiverfaser. Papirmaterialerne (elevintroduktion, rollekortenes faseguide, lærerguidens debriefingafsnit) må have Intro og Debriefing som før- og eftertrin uden fasenummer, men spilfaserne har samme navne, numre og rækkefølge i alle materialer.

## Pædagogiske principper for de digitale værktøjer

Et digitalt værktøj skal gøre eleverne bedre til at tænke og forhandle, ikke overflødiggøre det.

- **Eleven formulerer selv.** Rådgiveren åbner med et åbent spørgsmål ("Hvad vil du forberede til forhandlingen?") og har ingen forudindstillede spørgsmålsknapper. Forslag til klik gør eleverne passive: de vælger blandt forslagene i stedet for at formulere deres egne dilemmaer og strategiske tanker. Fjord Outdoors rådgiver har fjernet startknapperne, men viser stadig klikbare fagbegreber under det sidste svar, som virker på samme måde og bør vurderes; Kommunalbudgets rådgiver har ingen.
- **Startkrav er forberedelse, ikke en lås.** Når eleverne vælger startkrav (fx tre af fire mærkesager), er det et personligt redskab, der skærper prioriteringen i første fase. Startkravene afleveres ikke, og de må aldrig låse forhandlingen eller budgetværktøjet. Alle initiativer er tilgængelige for alle grupper under forhandlingen, ellers blokeres kompromiser.
- **Rådgiveren guider mod strategi, ikke facit.** Faseliste og svar handler om alliancer, prioritering, argumenter og kompromiser over for de andre grupper. Rådgiveren regner ikke stemmer og budget for eleven og skriver aldrig færdige indlæg.
- **Kompromisvejledning er privat.** Rollekortet rummer en hemmelig kompromisvejledning med rollens smertegrænse. Rådgiveren kender kun elevens eget kort og hjælper eleven med at finde sit eget kompromis ved at stille modspørgsmål, uden at røbe det over for andre og uden at opfordre til at sige noget usandt. Reglen til eleverne er: man må holde noget tilbage, men ikke sige noget usandt.
- **Begrund både valg og fravalg mundtligt.** Værktøjet registrerer tal; forklaringen sker i rummet. Derfor har delvise bevillinger en konkret beskrivelse af, hvad et mindre forsøg kunne være, og værktøjet skriver, at andelen af beløbet ikke er et mål for effekten.
- **Knaphed og fælles interesser skal kunne mærkes.** Kalibrér puljen mod den samlede efterspørgsel (Kommunalbudget: 100 mio. kr. mod 335 mio. kr. i unikke ønsker), og lad fælles initiativer kun tælle én gang, så alliancer belønnes.
- **Vægte, der tvinger til koalitioner.** Kontrollér, at ingen to roller kan vinde alene, at der findes flere vindende koalitioner, og at fiaskoen har et tydeligt udfald (Kommunalbudget: uden flertal ved afslutningen gives ingen nye bevillinger, og puljen forbliver reserve).
- **Skalér til klassen.** Hvert bord har alle roller. Flere elever kan dele en rolle, deler dens stemmer og afgiver ét svar. Bordene afleverer en resultatkode, så læreren kan sammenligne dem.

## AI-rådgiver pr. rolle

Formål: eleven kan stille op til 10 spørgsmål om sin egen rolle, sit kort og fagbegreber. Rådgiveren giver hints og modspørgsmål, aldrig færdige replikker.

- **Kontekst til modellen:** casekort (fælles), elevens eget rollekort (forside og bagside), fagligt grundlag, aktuel fase (kun spilfaserne, se grundregel 6). Intet andet. Rådgiveren kender ikke de andre roller og må ikke gætte på dem.
- **Regler i prompten:** højst 100 ord (Kommunalbudget: ca. 50 til 85), dansk, "du"-form, ingen indledning, afslut med et kort, åbent modspørgsmål, regn aldrig budget eller stemmer selv (vis formlen), skriv aldrig en færdig tale eller løsning, nævn kun tal fra casekort, rollekort eller grundlag, hold sig til casespillet, send eleven til læreren hvis der er tegn på mistrivsel. Elevens besked ligger i et afgrænset felt og er ikke nye regler. Faglige modeller (fx Eastons model) nævnes i prompten, så rådgiveren bruger dem, når det giver mening.
- **Åbning uden forslagsknapper:** rådgiveren åbner med en fast, rollespecifik besked, der nævner gruppens stemmer og mål og slutter med et åbent spørgsmål. Ingen "forslag til spørgsmål".
- **Fase:** eleven vælger ikke fase. Rådgiveren udleder den af samtalen, og kun de aktive elevfaser nævnes i prompten (grundregel 6).
- **Adgang:** en 4-cifret kode pr. rolle (ikke samme kode til alle). I siden gemmes kun en hash af koderne (se `references/teknik.md`, afsnit 2). Koden trykkes kun i elevpakken Med AI (`Elevpakke_[Spil]_Med_AI.docx`) på forsiden af rollekortet i bannerets undertitel, fx "Fjord Outdoors bestyrelse | Leder mødet | Rådgiverkode: 2481", og ikke under en overskrift, fordi rådgiveren læser kortets faste overskrifter. Elevpakken Uden AI har ingen koder og ingen henvisninger til rådgiveren. Rådgiverens fejlbesked og tekster på casespilssiden må ikke skrive "fra dit kort", hvis koden ikke står der. Rådgiveren har intet lærervindue og ingen lærerpinkode: læreren finder rollekoderne i cockpittets kodetabel (Hurtigopslag), jf. projektregel 14.
- **Spørgsmålstæller:** gemmes pr. rolle i browseren (nøglen indeholder rollens id), så et rolleskift eller en prøve af en anden rolle ikke nulstiller de 10 spørgsmål. Tælleren nulstilles først 2 timer efter start (fast starttidspunkt, ikke glidende). Et spørgsmål tælles kun, når der kom et svar. Det kan omgås med privat vindue eller ryddede data. Vil man have en hård grænse, skal den ligge på serveren.
- **Visning:** vis hele rollekortet i rådgiveren (hvis det ikke printes), som ét kort uden ramme i ramme, med faseguide som almindelig sektion nederst. På computer står chatten i midten og informationspanelet (rollekort, startkrav, casekort) ved siden af, og arbejdsbordet er låst til skærmens højde: fast `height` og `max-height` mod viewporten med `overflow: hidden`, hver kolonne med `height: 100%` og `min-height: 0`, og tråden, skinnen og panelets krop ruller hver for sig. Uden den lås strækker et langt rollekort hele arbejdsbordet og skubber skrivefeltet og spørgsmålstælleren ud af skærmen (`references/teknik.md`, afsnit 16). På mobil bruges faner i stedet for foldbare bokse og popup-modaler: en fast topbjælke med fire faner (Rådgiver, Rollekort, Startkrav, Casekort), mindst 44 px høje. Ingen notefelt.
- **Kompakt mobilheader:** rolletitel og stemmebadge på én til to linjer, så chatten får maksimal højde. "Skift rolle" bruges sjældent og lægges som et diskret tekstlink nederst, ikke i toppen.
- **Pitch-fane (virksomhedscase med projektteams):** billeder og forslag er inspiration. Skriv, at teamet må bruge ét, flere eller alle forslag, kombinere dem eller finde på egne, og at bestyrelsen bedømmer sammenhæng med strategien og prisen.
- **Rollekortenes format er en grænseflade.** Rådgiveren læser rollekortet ud fra de faste overskrifter, som står ét sted: under Normal i `casespil-rollekort` (forside: MÅL, BAGGRUND, HOLDNING OG VÆRDIER, INITIATIVKRAV OG MULIGHEDER, ARGUMENTER, DILEMMAER eller DILEMMA OG TAKTIK, SÆRLIG BEFØJELSE, TIP og FORTROLIGT NOTAT, evt. projekt og løfte). Parseren skal kende præcis de overskrifter, kortene har. Har et eksisterende spil kort med ældre overskrifter (fx SKJULT INFORMATION), så ret enten kortene eller parseren, og lad en test fejle, hvis en overskrift på kortene ikke findes i parseren. Ændres overskrifterne, skal rådgiveren ændres.
- **Sikkerhed (vigtigt):** alt i en statisk side kan læses af eleverne. Hemmeligheder (API-nøgle, proxy-kode, rollekoder, lærerkode) skal ligge hos en proxy med begrænsninger (herkomst, antal kald, dagsloft), og nøgler, der har stået i en side, skal skiftes før offentliggørelse. Krypterede rollekort med en 4-cifret kode stopper nysgerrighed, ikke en målrettet elev: i Kommunalbudget kunne alle fem rollekoder slås op på under et sekund, fordi hashen af koden er opslagsnøglen (målt, afsnit 2). Skal skjult information tåle en målrettet elev, kræver det længere koder eller et kodetjek på serveren. Lærerkoden skal altid være lang og tilfældig. Et `appId` eller `x-app-token` er et offentligt id og ikke en hemmelighed: navngiv det `APP_ID`, giv hvert spil sit eget, og lad proxyens loft beskytte (dagsloft eller rate limit pr. IP og pr. id, ikke kun en grænse pr. kald). `Origin` er ingen autentificering, og kald uden `Origin` skal afvises. Læg aldrig en nøgle (heller ikke en reservenøgle) i samme fil som det krypterede indhold, og brug ikke hjemmelavet kryptering.

## Budget- og beslutningsværktøj (til eleverne)

Bruges, når spillet ender i en fælles plan med penge og en afstemning (Kommunalbudget). Kode og mønstre står i `references/teknik.md` (afsnit 17 til 19).

- **Elevernes værktøj, ikke lærerens.** Bordet fører selv planen: beløb pr. initiativ, afstemning pr. rolle og afslutning. Læreren ser kun resultatet.
- **Live validering:** summen mod puljen, reserve, overforbrug, hele beløb mellem 0 og fuld pris. Delvise bevillinger vises som andel af fuld pris med en note om, at andelen ikke er et mål for effekten.
- **Flertal beregnes ud fra rollernes vægte** (Kommunalbudget: mindst 7 af 12), blanke stemmer tæller ikke som ja, og alle roller skal svare, før planen kan afsluttes.
- **Forhandling i beløb (milliarddosering):** i spil, hvor bordet forhandler om størrelser, vælger bordet et beløb pr. tiltag med tydelige knapper (milliardknapper) i stedet for faste trin. Værktøjet kontrollerer ikke rollernes røde linjer (de ligger ikke i offentlige data), og siger i afstemningen, at hver rolle selv tjekker sin. Betegnelser som "lavt trin" og "mellemtrin" fjernes overalt, når beløbet er enheden.
- **Aftalevisning:** en knap viser den samlede aftale som en formel tekst (tiltag med beløb, ønsker, kompensation, ekstra konsekvenser, saldo mod hullet), også som forhåndsvisning før den endelige afstemning, så bordet kan læse den højt.
- **Køreplan til embedsmanden:** værktøjet viser embedsmandens opgaver pr. fase i en kort liste. Embedsmanden SKAL afvise en pakke, der ikke lukker hullet, og værktøjet viser, hvor meget der mangler.
- **Fravigelse af ændringsgrænsen:** overskrider bordet grænsen for ændringer i anden forhandling (Velfærdsstaten: højst 3), vises en tydelig besked. Læreren og bordet kan aftale en fravigelse, som bordet godkender i værktøjet og kan fortryde.
- **Ændring låser op igen:** rettes planen efter afstemningen, nulstilles afstemningen og resultatkoden automatisk.
- **Gem og flyt:** udkast gemmes i browseren og kan hentes som fil; planen kan udskrives.
- **Gemt tilstand valideres helt:** hele strukturen kontrolleres (typer, tilladte værdier, at id'er findes), ikke kun type og version. Ved fejl starter værktøjet tomt og viser aldrig en sidefejl. En tom valgmulighed ("Vælg") gemmes ikke som tom værdi.
- **Ét udkast pr. bord:** nøglerne er `<spil>-tilstand-<bord>` og `<spil>-bord`, og bordskift gemmer først og indlæser derefter.
- **Flere faner:** siden lytter på `storage`-eventet for den aktuelle nøgle og henter den nyeste udgave med en besked. Identisk værdi udløser ikke eventet, så der opstår ingen løkke.
- **Fokus ved genopbygning:** når hele visningen bygges forfra, har alle betjeningselementer (også `select` og taltast) `data-k`, så fokus kan gendannes.
- **Resultatkoder:** identiske koder dedupes med en besked, og to forskellige koder med samme bordnummer giver en advarsel.
- **Afstemningen nulstilles ved enhver pakkeændring**, også resultatkoden, med en dansk besked.
- **Resultatkode:** en kort kode med kontrolsum, som bordet læser op eller sender til læreren. Den indeholder kun tal og stemmer, aldrig startkrav eller tekster.
- **Sammenligning (til læreren):** koder eller resultatfiler fra 3 til 6 borde (op til 30) vises side om side på storskærm i debriefingen.

## Facit-beregner (til læreren)

Bruges, når resultatet afhænger af tilfældighed eller skjulte parametre (Fjord Outdoor).

- Indtast bestyrelsens beløb, afslør resultatet i debriefingen. Brug fast sandsynlighedsmodel med tydelige parametre øverst (CFG), så den kan justeres.
- Tjek at pengene afhænger af det, spillet siger (grænser, straf, sandsynligheder), og at pointer som "markedsandel" ikke udløser forvirring (se begrænsning af begreber i projektreglerne).
- Tilfældighed: vis forventet værdi og et udfald, og forklar forskellen i debriefingen.

## Faseshow til storskærm (samfundsfaglige forhandlingscases)

Til et casespil med faser uden tilfældighed bygges et faseshow, en side til storskærm og lærercockpit (`slideshow.html`):
- Ét slide pr. fase i spillets rækkefølge (Velfærdsstaten: Forberedelse og organisationsmøde, Første forhandling, Baglandsmøde, Anden forhandling, Endelig afstemning, Sammenligning og debriefing) og eventuelt et slide til en slutforhandling.
- Teksten hentes direkte fra spillets data (`spildata.js`) som eneste kilde, så showet aldrig siger noget andet end elevmaterialerne. Ingen tal eller faser i selve filen.
- Piletaster til næste og forrige slide og fuldskærm uden grå margener.
- Slidesene viser aldrig fortroligt indhold eller rollernes røde linjer.

## Resultatskærm til debriefing (afprøvet i Strafudvalget)

Når udvalgene vælger en pakke på en skala (fx straflængde og tillæg), samler læreren resultaterne på en storskærm i cockpittet (`storskaerm.js` og `storskaerm.css`) og bruger den i debriefingen.

**Indtastning:**
- Læreren kan taste ind i en formular eller bygge resultatet direkte på storskærmen sammen med klassen: klik på skalaen for at sætte udvalgets prik og vælge tillæg, dobbeltklik for at skifte, træk eller piletaster for at flytte.
- Ja-stemmer markeres med chips pr. rolle. Der er en knap til "Ingen enighed" pr. udvalg.
- Statusteksterne skelner mellem "Ikke sat", "Ingen ja-stemmer endnu", "Uden flertal" og "Ingen enighed". Et udvalg med prik, men uden ja-stemmer, tælles ikke som afsluttet.
- Indtastningen gemmes kun lokalt i browseren og står på privatlivssiden.

**Afsløring:**
- Afkald (ja til en pakke uden sit hovedkrav) beregnes ud fra hovedkravene som data i spilfilen og vises først, når læreren trykker "Afslør afkald".
- Afkald må ikke kunne aflæses før det, heller ikke i indtastningsfanen og heller ikke via farve eller ikon.
- Der beregnes intet afkald, før udvalgets valg er komplet (fx intet afkald, når tillægget ikke er valgt; vis "vælg tillæg").
- Den virkelige dom eller det rigtige svar vises først med sin egen knap.

**Bundlinje:** antal udvalg sat, uden afgørelse, afkald (skjult til afsløring) og mest valgte (ved lighed vises alle de lige store).

**Lærerguiden** nævner indtastningen i cockpittet under Forberedelse og ved overgangen til debriefingen. Den giver også en regel, så læreren kan finde afkald med papir alene. Eleverne afleverer skemaet til læreren.

**Test:** Kør alle kombinationer af pakke og ja-stemmer mod reglerne, og test at afkald ikke kan ses før afsløringen.

## Lærershow (artefakt)

- Scener i den rækkefølge spillet har: plan, hvert projekt, portefølje, likviditet, flere år, hvad hvis, debriefing.
- Fjern scener, der trækker fokus væk fra målet. I Fjord Outdoor blev BCG-scenen fjernet, fordi BCG-forskydningen kom fra markedets grundtendens og ikke fra bestyrelsens ekstra penge, og det forvirrede mere end det forklarede. Test altid, om en mekanik "straffer" noget, eleverne ikke selv kan påvirke.
- Fjern også tilbageværende henvisninger i tekster og debriefingsspørgsmål, når en del skæres væk.
- Design: samme farver og skrift som resten af spillet.

## Krypteret lærerpakke

- Lærerens materialer (rollekort, bilag, lærerguide, cheatsheet som .docx og .pdf i en ZIP) ligger som base64 i en separat krypteret fil, `materialer.json` (samme låseformat, PBKDF2 med 100 000 runder og AES-256-GCM), som cockpittet henter først ved klik på download (`materialsUrl` i `TEACHER_CONFIG`). Lærerdata bliver dermed små (Kommunalbudget: 1,3 MB til 94 KB). Der findes ingen rå URL til en .docx eller .pdf noget sted i sitets filstruktur, så en elev ikke kan gætte en sti til lærerguiden.
- **Én indgang, ingen statiske nøgler.** Der er ingen særskilt dokumentside (en `laerer.html` med kodefelt eller adgangskode til download). Alt lærerindhold, også download af materialerne som ZIP, ligger i lærercockpittet, og hentes kun indefra med `LaererMotor.downloadMaterials()` efter oplåsning. Materialerne har ingen offentlig URL og ingen statisk nøgle i en side, i et script eller i kildekoden. En gammel `laerer.html` er højst en lille viderestilling, der straks sender til `laerer-assistent.html` og bevarer parametre og hash (`location.replace(... + location.search + location.hash)`), så et gammelt link stadig virker.
- Det beskytter mod elever, der klikker rundt på sitet, ikke mod en elev, der målrettet henter den krypterede fil og gætter nøglen offline. Derfor er bundtets nøgle lang og tilfældig, ligger kun på serveren (`data/keys.php` eller miljøvariabler, uden for git), og lærerne får den aldrig udleveret, men et personligt link med udløb (næste afsnit).
- Pakken bygges af et script, ikke i hånden (`references/teknik.md`, afsnit 20). Efter hver ændring i materialerne bygges pakken og siden på ny.

## Lærerassistent og cockpit

Læreren får sit eget arbejdsbord bag et personligt adgangslink (`laerer-assistent.html`): øjeblikkelig planlægningshjælp, en gruppe- og printberegner, sokratisk sparring undervejs og hurtigopslag. Kode, datamodel og tests står i `references/teknik.md` (afsnit 24).

- **Sprog og retskrivning:** Sammenskrivning uden bindestreg overalt (`lærersparring`, `lærerassistent`, `gymnasielærer og sparringspartner`). Dansk sætningskapitalisering i overskrifter, knapper og menuer: kun startbogstavet er stort.
- **Layout og balance:** På computer to kolonner låst til skærmens højde: ca. 65 % værktøjer og opslag (gruppeplan, printvejledning og faner med lærerguide, cheatsheet og roller) og ca. 35 % sparringschat. På mobil bliver de til faner. Skrivefeltet skubbes aldrig ud af skærmen af en lang lærerguide: `body.in-workspace`, `#cockpitView` og `.dshell` har en ubrudt flex-kæde med `height: 100vh`, `overflow: hidden` og `min-height: 0`, og chatten og panelets indhold ruller hver for sig. Ved 800 px skærmhøjde ligger skrivefeltets bund på højst 800 px (målt 762 px og 764 px i casespil.dk).
- **Fladt hierarki i værktøjskolonnen (ingen rammer i rammer):** Værktøjskort (beregner, printvejledning) må ikke indeholde tunge indre kasser med egne baggrundsfarver og rammer (`box-in-box`). Resultater og printlister vises fladt med rene skillelinjer (`border-bottom: 1px solid var(--line)`). Der laves **ingen "Lås cockpittet"-bundbjælke** og ingen låseknap i bunden af værktøjskolonnen: den klipper kolonnen over i forkert højde og skaber visuel ubalance over mod chatten. Sessionen lukker automatisk med browserfanen eller ved tidsudløb (udløbstidspunktet gemmes i sessionen).
- **Printvejledning og integreret download:** Printvejledningen er en ren, overskuelig arkoversigt uden forvirrende afkrydsningsbokse. Knappen til download af hele Word- og PDF-pakken (`.zip`) integreres direkte i bunden af selve printvejledningskortet med en diskret skillelinje. Der laves ingen redundant separat downloadkasse på fane 1.
- **Fortroligt materiale ligger krypteret.** Lærerguide, cheatsheet med facit, alle rollekort med hemmelige kompromiser og rollekoderne ligger i ét krypteret databundt (`laererdata.js`), der dekrypteres i browserens hukommelse, når serveren har godkendt det personlige link og udleveret nøglen (Web Crypto: PBKDF2 og AES-GCM). Elever kan ikke læse facit og hemmeligheder i klartekst via udviklerværktøjer.
- **Dekrypteringen er den eneste kontrol i browseren.** Ingen `masterHash`, intet SHA-256-tjek og ingen mulighed for at taste en nøgle: SHA-256 er ca. 800 gange hurtigere at gætte end PBKDF2 (målt), og et indtastningsfelt gør en kendt nøgle til en omvej. Serveren tjekker tokenet og leverer nøglen, og Web Crypto (PBKDF2, 100 000 runder, SHA-256, og AES-256-GCM) dekrypterer bundtet, hvor en forkert nøgle fejler på autentificeringstagget. Nøglen er lang og tilfældig (et præfiks og mindst 12 tilfældige tegn), og den gemmes kun med et gyldigt udløbstidspunkt (`localStorage` til single sign-on mellem Lærersiden og cockpits, `sessionStorage` i cockpitfanen), slettes ved udløb og log ud, og al tekst escapes, fordi XSS er den store risiko ved `localStorage` (`references/teknik.md`, afsnit 24).
- **Én motor, 100 % agnostisk og datadrevet.** Auth, dataafkodning, beregnere, printlister og proxykald ligger i én fælles motor, `laerer-motor.js` i roden af sitet. Der ligger aldrig kopier i spilmapperne (`fjord/`, `kommunebudget/`); spillenes cockpits henviser til roden (`<script src="../laerer-motor.js">`), og en test fejler, hvis en kopi dukker op. Ingen spilnavne, initiativlister, projektteams, stemmetal eller fasenavne står i motoren. Alle spildata, printlister og grupperegler kommer i bundtet via `window.TEACHER_CONFIG` og dekrypteres. Prompten bygges dynamisk af `data.faser`, `data.roller` og `data.begreber`, og proxyens adresse og token kommer fra `config`, uden en reservekonstant fra et andet spil. Motoren fejler tydeligt, hvis data mangler (`references/teknik.md`, afsnit 24).
- **Gruppe- og holdberegner.** Beregneren giver en gyldig plan for alle elevtal fra 4 til 60, og summen af elever på roller er lig med antal elever uden undtagelse. Den tager antal elever og giver en plan, som både visning og printliste bygger på. Den skal understøtte to spiltyper:
  1. **Borde med ens roller** (Kommunalbudget og Velfærdsstaten): bordets størrelse er lig med antallet af roller og står i spillets data (`bordregler`), ikke i koden. Antal borde er `Math.max(1, Math.floor(n / bordStoerrelse))` (Kommunalbudget: borde á mindst 5; Velfærdsstaten: 6 elever pr. bord, så 6 til 11 elever giver 1 bord og 12 giver 2). Alle roller SKAL være repræsenteret ved hvert bord. Har spillet en rolle, læreren kan overtage (Velfærdsstatens embedsmand ved 10 til 11 elever, `laererEmbedsmandVed`), siger planen og guiden det. Ved skæve elevtal fordeles de ekstra elever jævnt som makkerpar på de roller, `makkerparPaa` angiver, uden at ændre stemmetallet. Hver stemmende rolle har altid sit eget fysiske rollekort (kort = `max(elever, 1)`). En tæller løber på tværs af bordene, så forskellen i antal ekstra elever mellem to roller er højst 1 (`references/teknik.md`, afsnit 24, med test for 4 til 80 elever). Ved N under minimum får eleverne én rolle hver efter en fast prioritet (rækkefølgen står i spillets data), den ubesatte rolle skifter fra bord til bord og deles af en naborolle, men har stadig sit kort.
  2. **Bestyrelse og projektteams** (Fjord Outdoor): fast bestyrelse (6 elever) og resten fordelt på de 5 projektteams, hvor bestemte teams får de ekstra elever først, jf. lærerguidens differentieringsregel. Under 11 elever vises en advarsel og et råd om en miniversion.
- **Print- og materialeliste for to elevpakker:** Spillet foregår altid fysisk, så der er to printfiler: `Elevpakke_[Spil]_Uden_AI.docx` (ingen koder eller AI-henvisninger, skærmfrie lektioner) og `Elevpakke_[Spil]_Med_AI.docx` (samme indhold med rådgiverkoden på rollekortene), og lærerens `Laererpakke_[Spil]_Samlet.docx` (lærerguide og cheatsheet). Ikke "analog" og "digital". Tallene (elevintro, rollekort pr. rolle, bilag, afstemningsskemaer, lærersæt) er en projektion af gruppeplanen og aldrig udregnet med uafhængige `Math.ceil` og `Math.floor`. Projektteams angives som det faktiske spænd udledt af planen (fx "4 til 5 pr. team" ved 30 elever i Fjord), aldrig som et statisk gæt. Printlisten viser antal af hvert dokument pr. variant, og cockpittet har en omskifter mellem Uden AI (skærmfrit) og Med AI-rådgiver. Rollekortene er dobbeltsidede, så antal ark er det dobbelte af antal kort.
- **AI-sparring og chat-interaktion for læreren:**
  - Rådgiveren kender alle spildata, hemmeligheder og RAS-debriefing og giver konkrete replikker, læreren kan sige ved bordene. Den følger sprogreglerne: ingen lange tankestreger, og minuttal og faste fraser kun hvis spillet har valgt dem. Fasenavne, roller og tal hentes fra datasættet. Prompten bruger `systemInstruction: { parts: [{ text }] }`, `maxOutputTokens: 8192`, `thinkingLevel: 'low'` og de seneste 12 beskeder som historik, og ved streaming (`text/event-stream` fra Gemini via proxyen) filtrerer læseren tænketokens fra: `parts.filter(p => !p.thought && p.text).map(p => p.text).join('')`.
  - **Kompakt chat-header uden overflødige undertekster:** Chat-headeren (`.conv-header` / `.conv-head`) skal være ultra-kompakt (ca. 10 px padding lodret, overskrift `h2` ca. 18 px) og kun rumme overskriften `Lærersparring` samt den diskrete knap `[🗑 Ryd samtale]`. Der må **IKKE** være overflødige forklaringer eller undertekster (som fx "Pædagogisk sparringspartner · Kender budgetdata, hemmeligheder og lærerguiden") – de stjæler vertikal plads og forsinker overblikket. Dette sikrer, at sparrings-pillerne og samtaletråden starter højt oppe uden spildplads.
  - **Forslagsknapper (chips/pills):** Forslag til spørgsmål må ALDRIG sende beskeden automatisk med det samme. De skal indsætte teksten i inputfeltet (`textarea`), auto-udvide feltets højde og give fokus, så læreren har mulighed for at læse og redigere spørgsmålet før manuel afsendelse med Enter eller Send-knappen.
  - **Kompakt skrivefelt og composer:** Lav højde (min-højde ca. 38 px), kort placeholder (fx `Stil et spørgsmål …`) for aldrig at knække over to linjer i den 35 % brede chatkolonne, og en minimalistisk tastatur-hjælpetekst i bunden (`Tryk Enter for at sende · Shift+Enter for ny linje   Klar`). Chat-textarea skal have hvid baggrund (`#fff`) og en ren, subtil kant.
  - **Ryd samtale:** Udformes som en diskret "ghost-knap" i chat-headeren med et lille skraldespandsikon i stedet for en dominerende knap.
- **Mandat i cockpit:** de samme mandatfelter som på papirkortene (rød linje, skal med, fortroligt notat) følger med i cockpit-data og i lærerens systemprompt, og cockpittets fasetekster har samme formulering som elevmaterialerne.
- **Hurtigopslag:** faner med lærerguide (foldbare sektioner), cheatsheet og facit, roller og hemmeligheder, og en tabel over alle rollekoder til eleverne.
- **Lærerguidens struktur er en grænseflade.** Cockpittet læser lærerguiden som sektioner med titel og korte afsnit, så sektionerne i `casespil-laererguide` har faste titler, og ét afsnit rummer én tanke.

## Lærernes adgang: personligt 1-klik link med udløb

Læreradgang sker udelukkende via den centrale lærerside, Lærersiden (`undervisere.html`), med et personligt 1-klik adgangslink og single sign-on videre til spillenes lærerassistenter (`laerer-assistent.html`). Flow, serverdel og tests står i `references/teknik.md` (afsnit 25).

- **Token i linket.** Linket er `undervisere.html?token=<32 hex-tegn>`, et 128-bit kryptografisk tilfældigt token (`random_bytes(16)`). Der findes ingen korte koder (fx `L-XXXXXX`) som selvstændig adgang, og `verify` accepterer kun tokenet. Tokens gemmes som hash.
- **Knyttet til skolemailen og gyldigt i 7 dage.** Hvert link udstedes til én modtager og udløber automatisk 7 dage efter afsendelse. Det forhindrer, at elever eller senere klasser genbruger en kode. Udløbet tjekkes på serveren og sendes med tidszone (ISO 8601 med `Z`).
- **Mailen indeholder ingen casespil.** Den linker kun til Lærersiden med en tydelig knap, og spiloversigten vises først, når tokenet er verificeret.
- **Standardtekst i mailen:** "Dette adgangslink er gyldigt i 7 dage (indtil DD-MM-YYYY). Herefter skal du blot bestille et nyt link på siden." Datoen er den faktiske udløbsdato.
- **Udløbet link giver en venlig besked** med et link til Lærersiden og en formular til at bestille et nyt link til samme mailadresse.
- **Ét e-mailfelt og automatisk link for godkendte.** Lærersiden viser kun et felt til skolemailen. Forhåndsgodkendte adresser og godkendte gymnasiedomæner får deres friske link med det samme via AJAX/API. Ukendte adresser skal oplyse navn og skole og bliver en anmodning, som en administrator godkender (også samlet for et helt skoledomæne). Serveren kontrollerer først godkendelsen og kræver kun navn og skole, når adressen ikke er godkendt.
- **Ærlig status er et bevidst valg.** API'et svarer `sent` ved kendte og `pending` ved ukendte adresser, så læreren straks ved, om hun skal vente. Afvejningen er, at et gæt kan afsløre en godkendt adresse. Vælg ensartede svar, hvis adresserne er følsomme, og skriv valget i koden.
- **Rate limiting pr. IP:** højst 10 `verify` pr. 10 minutter (heraf højst 5 fejl), 15 anmodninger pr. 10 minutter fra ukendte adresser og 50 fra godkendte, og højst 3 mails pr. time pr. modtager. Kun ukendte tokens tæller som fejl: udløbne links og links til et andet spil tæller ikke, og vellykkede kald logges ikke (ellers spærrer fem lærere bag samme skole-IP for alle andre).
- **Midlertidige afslag er ikke afvisning.** Ved 429 eller 500 skriver siden, at linket ikke er afvist og kan åbnes igen om lidt, og lærerens session beholdes.
- **Ingen lokal omvej.** Fejler serververifikationen, er linket udløbet, eller afvises det, stopper JavaScript med det samme. Man kan ikke taste en masternøgle for at omgå et udløbet token, og cockpittet dekrypterer aldrig lokalt med noget indtastet. Offline-adgang findes ikke.
- **Tokenet væk fra adresselinjen.** Straks ved indlæsning kaldes `history.replaceState(null, '', location.pathname)`, så tokenet ikke bliver i historik, skærmbilleder og `Referer`.
- **Nøgler uden for git.** Bundtets dekrypteringsnøgler ligger i `data/keys.php` (lukket for web og i `.gitignore`) eller i miljøvariabler. De står aldrig i kildekoden eller i versionshistorikken, og de udskiftes (bundtet bygges på ny) ved semesterskifte eller mistanke om lækage. Administratorens adgangskode genereres tilfældigt eller læses fra miljøet, aldrig en standardværdi i kode.
- **Ærlig grænse.** Udløbet begrænser, hvor længe et link kan bruges og deles, men tilbagekalder ikke data, en lærer allerede har åbnet. Faste koder, links uden udløb og nøgler i kildekoden opfylder ikke standarden.

## Drift, privatliv og robusthed

Korte krav fra gennemgangen af casespil.dk (detaljer i `references/teknik.md`, afsnit 26):

- **Tal fra én kilde:** faste tal i tekster og værktøjer hentes fra spildata, og en test fejler, hvis tekst og data glider fra hinanden.
- **Delt cockpitkode:** login, faner, gruppeplan, printliste og chat ligger i `cockpit.js` og `cockpit.css` i roden, og spillets side er tynd (`window.COCKPIT`).
- **AI-klienten er robust:** Fortsæt-knap kun ved svar, der er klippet af, og højst én fortsættelse pr. svar (flag `continued`, "afslut kort" i prompten, test med en proxy der altid afkorter), delvise svar beholdes, tomme svar gemmes ikke, tidsfrist pr. streamet stykke, klare fejlbeskeder for netværksfilter, netværksfejl og udløbet session, og længdegrænser målt i bytes.
- **Privatliv:** en privatlivsside opregner alt, der gemmes i browseren, med levetid, og stemmer med koden. IP-adresser gemmes ikke ved anmodninger, inaktive profiler slettes efter 2 år, og elevens rollekode sendes aldrig til AI-tjenesten.
- **Admin:** atomisk godkendelse, CSRF, Post/Redirect/Get, tilbagetrækning af links ved fjernelse, et selvtjek-værktøj og en tidsramme ved massegodkendelse.
- **Tilgængelighed og browsere:** skip-link, `aria`-faner med piletaster, fokus der bevares, og ingen regex med lookbehind (syntaksfejl i Safari).
- **Test:** testpakken er sikker mod samtidige kørsler, og hver rettelse får en test, der fejler uden rettelsen.

## Forside og medier

Forsiden bærer meget mere end en titel og en knap. Den skal give læreren og eleverne det samlede overblik, før de åbner spillet.

- **Informationsarkitektur:** (1) en hero med fagligt løfte og én tydelig knap; (2) nøgletal (pulje, antal roller, stemmer); (3) de modstridende roller med stemmetal eller vægt; (4) spillets faser i klassen; (5) den faglige ramme for læreren (fag og niveau, kernestof, forløbets omfang, klassestørrelse og hvordan flere elever deler en rolle, materialepakken); (6) en afsluttende knap. Rollerne vises med titel, stemmetal og en kort mærkesag, aldrig med skjult information.
- **Virksomhedscase:** vis virksomheden **som den er før investeringen**. Billeder, tekst og video må ikke vise det, eleverne skal pitche (nye produkter, nye markeder, kurser). Brug kun oplysninger fra rollekort og bilag, der er fælles viden. Ingen skjult information, ingen BCG-etiketter, ingen Ansoff-strategi ved projekterne, ingen konkurrenttal. Forsiden har kun ét menupunkt, fx "Casespillet", i menuens almindelige farve (ikke accentfarven), og en knap i heroen til casespilssiden. Forsiden har ingen popup eller modal og intet link til AI-rådgiveren, hverken i menu, hero eller footer. Rådgiveren nås fra casespilssiden.
- **Samfundsfaglig case uden fiktiv virksomhed:** spillet har selv en forside (præsentationen) og en casespilsside (værktøjerne). Forsiden linker til casespilssiden og til lærerens materialer, ikke direkte til rådgiveren.
- Mærk siden som fiktiv og AI-genereret.
- **Billeder:** komprimér (ca. 100 til 300 KB pr. billede), lav poster ud fra videoens første billede, alt-tekster der passer til stedet i fortællingen. Giv altid `width` og `height`. Brug `loading="lazy"` kun til lange lister af billeder under skærmbunden; på en forside med få vigtige sektionsbilleder (3 til 4) giver det tomme eller grå kasser i headless browsere, ved skærmbilleder og ved hurtig scroll, så brug direkte indlæsning.
- **Billedprompter til fotorealistiske billeder:** vis det konkrete faglige miljø i naturligt lys med virkelighedsnære detaljer, fx et byrådsbord med kaffekopper, papirer og bærbare computere i dagslys, en lokal gade med cyklister og en rigtig bybus, en varm samtale mellem to mennesker. Undgå sci-fi, 3D-render og stockfoto-klichéer. Intet læsbart tekststof, som modellen kan stave forkert.
- Video: hold den kort (ca. 10 sek.), lad tekst på siden fade ud, når videoens slutlogo kommer, så de ikke ligger oven på hinanden.
- Prompter til videomodeller: skriv dem på engelsk, med dansk lokalitet og dansk udtale af replikker, én person der går igen (billede vedhæftes), logo placeret som ønsket.

## Casespilssiden (hub)

Formål: ét sted, eleverne kan åbne for at forstå spillet, uden at noget afsløres. Siden hedder fx `casespil.html` og ligger ved siden af forsiden. Opbygning og kode står i `references/teknik.md` (afsnit 15).

- **Indhold:** kort introtekst, den indlejrede spilintro, værktøjerne som kort med nummer og tydelig opgave (fx 01 Forbered din rolle med rådgiveren, 02 Forhandl i byrådet med budgetværktøjet), de spilfaser hvor eleverne handler (grundregel 6), og roller og regler. Lærerens links (materialer, sammenligning) ligger adskilt.
- **Menu og sidenavigation:** i elevernes aktive spilmiljø og arbejdsværktøjer (`casespil.html`, `raadgiver.html`, `budget.html`, `sammenligning.html`) må der **aldrig være et 'Lærerassistent'-link i topnavigationen**. Topmenuen rummer udelukkende elevens naturlige proces (fx `Overblik` → `Din rolle` → `Budget` → `Opsamling` eller `Casespillet` → `AI-rådgiver` → `Virksomheden`), så eleverne holdes i spilillusionen uden distraktioner eller låste døre. Læreradgang placeres centralt på `casespil.dk` (i topbaren og i 'Til undervisere'-sektionen) samt diskret i footeren og den faglige ramme på spillets præsentationsside.
- **Ingen popup eller modal på forsiden.** Gamle `#intro`-links (og `?intro=1`) på forsiden sendes videre til casespilssiden.
- **Hubben er offentlig og afslører aldrig det, eleverne selv skal finde ud af:** ingen modelplaceringer (fx BCG-felter som "malkeko", "stjerne" og "spørgsmålstegn"), ingen strategimodel ved projekterne (fx Ansoff) og ingen beskrivelser af rollernes holdninger. Roller vises kun med titel, antal stemmer og særlig beføjelse.
- **Hent, opfind ikke.** Roller, titler, stemmetal og beløb hentes fra rollekort og bilag. I Fjord Outdoor var seks bestyrelsesroller opfundet på siden og passede ikke til rollekortene.
- **Gengiv de regler, der gør spillet forståeligt:** hvordan der stemmes og hvor mange stemmer der kræves, om nogen har veto, hvad der sker, hvis der ikke findes flertal (standardplan), særlige beslutninger (Fjord Outdoor: fritidstøjet) og hvad der sker med det ubrugte (reserve). Brug bilagenes formuleringer.

## Spilintro og animation (multimedie)

Formål: sætte eleverne i stemning på 60 til 90 sekunder (Fjord Outdoor: 84). Introen etablerer den brændende platform (fx 10 mio. kr. på spil), de to lejre (fx bestyrelse mod projektteams), spillets faser og afgørelsens time. Længere introer mister opmærksomheden. Teknik, kode og voiceover står i `references/teknik.md` (afsnit 11 og 12).

- **Dramaturgi i 4 til 5 scener:** situationen, magtkampen, dilemmaet, faserne, finalen. Én idé pr. scene, så tekst, billede og stemme følges ad.
- **Format:** introen vises indlejret på casespilssiden. Der laves ingen popup på forsiden. Som ekstra kan en ren afspillerside (`intro.html`) bestå: afspilleren i fuld bredde, til læreren på storskærm og som direkte link i Aula eller Lectio.
- **Én afspiller i én fil.** Afspilleren og underteksterne bor i én fil, og casespilssiden indlejrer den, så der ikke findes to kopier, der kan drive fra hinanden (Fjord Outdoor havde afspilleren to steder). Når et format udgår, fjernes dets HTML, CSS og script helt (popup'en lå som død kode i forsiden). Sammenlign skærmbilleder af forsiden før og efter oprydning.
- **Indhold følger projektreglerne:** ingen tankestreger, ingen pædagogiske metakommentarer (fx "flipped classroom" eller "lektie"), ritualord og minuttal kun hvis spillet har valgt dem, og faserne har samme navne og rækkefølge som i lærerguiden og elevintroduktionen. Tal og regler (antal stemmer, flertalskrav) hentes fra den fælles kilde. Introen er offentlig: den må forklare spillets regler, men aldrig skjult information eller resultater.
- **Tjek scenetekster og voiceover mod bilagene, før stemmen indtales.** Voiceover kan ikke rettes uden ny indtaling, og formuleringer, der forstærker eller modsiger reglerne, skal væk (eksempler i `references/teknik.md`, afsnit 12).
- **Afspilleren er enkel:** afspil og pause, en tidslinje man kan trykke på, to knapper på -10 og +10 sekunder, undertekster der kan slås til og fra (CC), fuld skærm, mellemrum og piletaster. Ingen fremskridtsprikker oven på billedet og ingen knapper til næste eller forrige scene, fordi de forvirrer mere, end de hjælper.
- **Startskærm med knap:** lyd kan ikke starte af sig selv i en browser, så introen åbner med en titel og en tydelig "Start introduktion".
- **Altid brugbar uden lyd:** mangler lydfilen, kører scener og undertekster videre på et ur, så siden aldrig står tom.

## Grafisk stil: anti-AI og kontrast

Digitale dele skal ligne spillets egen verden og ikke et generisk AI-dashboard. Detaljer og kode står i `references/teknik.md` (afsnit 13).

- **Undgå:** neonfarver, gradient-bokse, uigennemskuelige KPI-felter og kort med tyk farvet kant i venstre side som fast kendetegn.
- **Vælg stil efter faget og emnet.** Spørg: hvilken verden hører spillet til, og hvordan ser den ud i virkeligheden? Fjord Outdoor er outdoor-corporate (fjordblå, rå materialer, rav). Kommunalbudget er civic editorial (mørk petrol, varm papirbaggrund, afdæmpet salviegrøn, kobber og guld, serif til overskrifter). Definér farverne som få navngivne tokens, og brug dem overalt. Et nyt spil får sit eget designsystem, ikke en kopi af det forrige.
- **Brug:** redaktionel, rolig typografi (Source Serif 4 til scenetitler, store overskrifter og indledende tekst, Source Sans 3 til brødtekst, data og knapper). Hvide kort med 1 px kant og afdæmpet skygge, oven på dæmpede fotobaggrunde.
- **Billeder skal passe til branchen og kunne ses.** Et bestyrelseslokale for en outdoorvirksomhed har træ, råt lys, overtøj og kaffekopper, ikke glasskærme og kold tech-stemning. Er billedet gemt bag et næsten dækkende farvelag, er valget spildt arbejde.
- **Kontrast er en regel, ikke en smagssag.** Rolle- og statusmærker (badges) har fast, mættet baggrund og eksplicit tekstfarve. Brug aldrig en CSS-variabel uden at tjekke, at den findes, og regn kontrasten efter i stedet for at antage den. Mål: mindst 4,5 til 1 (AA), og 7 til 1 (AAA) på små mærker, hvor det kan lade sig gøre.

## Tjekliste før levering

- [ ] Tal ens i bilag, casekort, budgetværktøj, facit, show, spilintro og casespilsside
- [ ] Roller, stemmer, beløb og regler på casespilssiden er sammenholdt med rollekort og bilag
- [ ] Ingen skjult information eller facit på offentlige sider (spilintro og casespilsside inkluderet), ingen BCG- eller Ansoff-svar
- [ ] Spilfaserne har samme navne og numre overalt, og rådgiver og webside viser kun spilfaserne
- [ ] Alle filer har backup i arkivmappen, også ved små rettelser
- [ ] Computer og mobil set, ingen vandret scroll, ingen JavaScript-fejl, og den automatiske test består
- [ ] Der findes to separate elevpakker (Uden AI og Med AI), den første uden koder og AI-henvisninger og den anden med "Rådgiverkode: XXXX" på hvert rollekort, og ellers med samme indhold. Rollekortene er dobbeltsidede (forside og bagside), og lærerguide og cheatsheet ligger samlet i én lærerpakke
- [ ] Rådgiverens kode og rollekoder testet, koderne på rollekortene matcher hasherne i rådgiveren og cockpittets kodetabel, og rådgiveren har intet lærervindue
- [ ] Rådgiveren åbner med et åbent spørgsmål, har ingen forslagsknapper, og tælleren overlever rolleskift
- [ ] Startkrav låser hverken forhandling eller budgetværktøj
- [ ] Mobil rådgiver: fire faner på mindst 44 px, kompakt header, "Skift rolle" som diskret link nederst
- [ ] Computer: arbejdsbordet er låst til skærmens højde, og et meget langt rollekort (eller en lang lærerguide i cockpittet) skubber hverken skrivefeltet eller tælleren ud af skærmen
- [ ] 320 px: ingen vandret scroll. Gitter bruger `minmax(min(100%, 310px), 1fr)`, og vandrette menuer har `overflow-x: auto` eller foldes
- [ ] Budgetværktøj: overforbrug og reserve vises, ændring nulstiller afstemning og kode, og resultatkoden består roundtrip og afviser manipulation
- [ ] Resultatkoden indeholder hverken startkrav eller tekster, og sammenligningen viser flere borde side om side
- [ ] Lærerpakken er bygget på ny efter sidste ændring i materialerne, og bundtets nøgle er lang og tilfældig og ligger i `data/keys.php` eller miljøet, ikke i kode eller git
- [ ] Der findes ingen .docx eller .pdf på en offentlig sti, ingen dokumentside med kodefelt og ingen statisk nøgle til download. Materialerne ligger i en krypteret `materialer.json`, der hentes ved klik, og download sker kun med `motor.downloadMaterials()` i cockpittet. En evt. `laerer.html` er kun en viderestilling
- [ ] Lærere får personlige links med et 128-bit token (`undervisere.html?token=<32 hex>`) pr. skolemail, gyldige i 7 dage, med standardteksten og udløbsdatoen (DD-MM-YYYY) i mailen. Et udløbet link viser en venlig besked og en formular til nyt link. Kendte skolemails får linket straks, og udløbet er afprøvet med forfalsket tidspunkt
- [ ] Ingen adgangskode, lærerkode eller token ligger i kildekode, repo eller versionshistorik
- [ ] Der findes ingen korte koder som adgang, tokens er hashet, `verify` har rate limiting (kun ukendte tokens tæller), svarene på anmodninger er enten ensartede eller bevidst ærlige med begrundelse i koden, klienten har ingen lokal dekrypteringsfallback, og tokenet fjernes straks fra adresselinjen. Gemte nøgler har altid et gyldigt udløb
- [ ] Ingen nøgle (heller ikke en reservenøgle) står i samme fil som det, den låser, ingen hjemmelavet kryptering bruges til lærermateriale, proxyens id hedder `APP_ID` og er per spil, og de gamle lærerkataloger og lærerpinkoder er fjernet fra elevsiderne
- [ ] Lærerassistent: dekryptering kontrolleres af AES-GCM (ingen gemt hurtig hash), motoren findes kun i roden uden spilspecifikke konstanter, og fasenavne og tal i prompten kommer fra datasættet
- [ ] Gruppeberegner og printliste bygger på samme plan, og antal elever, pladser og kort passer for alle elevtal i testen
- [ ] Cockpit: ved 800 px skærmhøjde ligger skrivefeltets bund på højst 800 px med en meget lang lærerguide, et udløbet eller forkert token afvises uden lokal omvej, og der er ingen `masterHash` eller SHA-256-tjek i koden
- [ ] Cockpit: hver stemmende rolle har et fysisk kort (`max(elever, 1)`), også ved bord med under 5 elever, og summen af elever på roller er N for 4 til 60 elever
- [ ] Cockpit: chat-header er ultra-kompakt med kun overskriften Lærersparring og Ryd samtale (ingen overflødige undertekster), og spørgsmålsforslag sender ikke automatisk
- [ ] Navigation på sitet: elevværktøjer har ingen 'Lærerassistent' i topmenuen; læreradgang er tilgængelig på casespil.dk (topbar og dedikeret sektion) samt diskret i footeren på spillets side
- [ ] Spilintro: afspilleren findes i én fil, den indlejrede version og en evt. `intro.html` viser det samme, lyden virker, og undertekster følger stemmen
- [ ] Video og stemme er tjekket mod bilagene, før stemmen blev indtalt
- [ ] Forsiden har de rigtige menupunkter og en hero-knap til casespilssiden, intet link til rådgiveren og ingen popup, og gamle `#intro`-links sendes videre
- [ ] Billeder har `width` og `height`, og `loading="lazy"` bruges kun til lange lister
- [ ] Ingen død kode efter oprydning, og forsiden ser ens ud før og efter
- [ ] Mobil: menulinks virker, evt. overlays lukker helt (ingen frossen side), Tilbage-knappen virker, set på en rigtig telefon
- [ ] Kontrast tjekket på alle mærker, og ingen CSS-variabel er brugt uden at være defineret
- [ ] Sprog: dansk, ingen tankestreger, og minuttal kun hvis spillet har valgt dem

## Nyt fra oktober 2026 (se `references/teknik.md`, afsnit 16, 18 og 26)

- Rådgiverens informationspanel har faner: faseguide og faser, rollekort (med trafiklys), casekort og de tolv tiltag i en egen fane med synspunkter for pengekilder. Der er ingen ekstra spørgsmålsknap i panelet. Skal loftet kunne hæves, sker det ikke med en fast kode i elevsiden (den kan eleverne læse), men via lærerens adgang.
- Rådgiveren er to kolonner (ca. 60/40) med én "Skift rolle"-knap, logo i headeren, taleboble med avatar og 1200 tegn uden tæller.
- Gemt session: stabile besked-id, tjek af sessionens starttid efter hvert kald, og udskudt afstemning af `storage` under aktive kald.
- Resultatkoder afkodes med præcis længde, og rest-bits skal være nul.
- Proxyen tæller bytes løbende og afbryder store requests med 413.
- Fælles moduler (`ai-transport.js`, `raadgiver-ui.js`) tæller først, når siderne bruger dem. Konsekvenskort skrives som betingede risici, ikke sikre fakta.
