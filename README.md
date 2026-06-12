# PMF: Baze podataka

## Domaća zadaća (2026)

- Kolegij: [Baze podataka](https://www.pmf.unizg.hr/math/predmet/bazpod_b)

Zadatak dviju domaćih zadaa je osmisliti i izraditi svoju bazu podataka. 

### 1. domaća zadaća

Prva domaća zadaća tiče se konceptualnog i logičkog oblikovanja, te normalizacije baze podataka, a druga implementacije u SQL-u. Izbor tematike baze je slobodan, ali baza podataka treba imati nekog smisla, te za mogućnost ostvarivanja maksimalnog broja bodova, treba se sastojati od minimalno 4 entiteta i minimalno 3 veze.

Za prvu domaću zadaću potrebno je izraditi tekstualnu datoteku (word, pdf. i sl.) koja za osmišljenu bazu podataka sadrži sljedeće:
 - kratki uvod (objašnjenje ideje baze podataka, slično tekstovima zadataka s vježbi)
 - koncepualnu shemu za bazu podataka, tj. Chenov dijagram koji prikazuje sve entitete, veze i njihove kardinalnosti, te popratni tekst s atributima i primarnim ključevima entiteta i veza (za izradu dijagrama s tekstom možete koristi bilo koji alat - MS Word, Paint, Visio, itd.)
 - relacijsku shemu u tekstualnom prikazu s označenim primarnim ključevima (logičko
oblikovanje konceptualne sheme)
 - provjeru svih normalnih formi (1, 2, 3, BC, 4) za relacijsku shemu, te postupak izrade
sheme koja ih zadovoljava.

Cijela domaća zadaća se nalazi na [PDF](/BP-dz1.pdf).

### 2. domaća zadaća

Druga domaća zadaća tiče se fizičkog oblikovanja i korištenja baze podataka. Koristeći radnu okolinu s vježbi (```MySQL```) realizirajte u vašoj osobnoj bazi onu bazu koju ste osmislili u prvoj domaćoj zadaći. Tablice u vašoj bazi moraju imati bar 50 redaka (ukupno).

Dalje je potrebno pripremiti 5 upita od kojih:
 - Barem 3 moraju koristiti podatke iz dviju ili više tablica;
 - Barem 1 mora koristiti podatke iz tri ili više tablica;
 - Barem 2 moraju sadržavati klauzulu ```GROUP BY```;
 - Barem 2 moraju sadržavati ugniježdene ```SELECT``` upite.

Za svaki je upit potrebno pripremiti i:
 - Opis što upit vraća, tj. što predstavlja tablica koju računa;
 - Sam upit, tj. SQL naredbu;
 - Opis kako upit radi, tj. kako računa izlaznu tablicu.

## Baza podataka - zahtjev

Potrebno je osmisliti i realizirati bazu podataka koja može učinkovito poslužiti za potrebe skladišnog prostora. U fazi analize, utvrđeno je da skladište raspolaže s odredbenom količinom polica na kojima se može skladištiti materijal. Svaka polica je označena šifrom i pojedina roba može zauzeti jednu ili više polica.

Skladišni prostor se iznajmljuje i skladište vodi evidenciju o svom prostoru (zauzetosti), vrsti robe koja je uskladištena, starosti i roku upotrebe (za kvarljivu robu). Na kraju svakog tjedna se radi pregled podataka i provjerava da li postoji roba kojoj ističe rok u slijedećih mjesec dana — u slušaju da postoji — mora se poslati obavijest zakupcu police s informacijom da se robi bliži istek roka upotrebe i da ju mora preuzeti u slijedećih mjesec dana. Također postoji evidencija zakupaca prostora (kojima skladište iznajmljuje police) gdje su uneseni osnovni podaci 0 njima (naziv, adresa, kontakt podaci, ...) i ukupan broj polica koje su dosad iznajmili. Osnovni zahtjevi korisnika su slijedeći:

- omogućiti uvid u postojeće stanje: zauzetost i raspoloživost prostora
- omogućiti pregled uskladištene robe kojoj uskoro istječe rok upotrebe — i kojem zakupcu roba pripada
- zakup prostora (polica) u skladištu

## SQL

```SQL``` naredbe za stvaranje podataka i tesne podatke mogu se naći u mapi [```sql```](./sql/) i u samome dokumentu analize baze.

## Analiza baze podataka: Skladište

Konačna analiza nalazi se u [Analiza baze podataka - skladište](./AG2026%20-%20Analiza%20baze%20podataka%20-%20skladiste.pdf). Dobivenog iz [LaTeX dokumenta](/tex/main.tex). 

## Zaključak

U sklopu ovog rada provedena je analiza, modeliranje i implementacija baze 
podataka za upravljanje skladišnim prostorom. Na temelju zadanih zahtjeva 
identificirani su ključni entiteti, njihovi atributi te veze među njima, nakon 
čega je izrađena konceptualna i relacijska shema baze podataka.

Posebna pažnja posvećena je procesu normalizacije. Analizom relacija utvrđeno 
je da početni model nije u potpunosti zadovoljavao zahtjeve prve normalne forme
zbog mogućnosti pohrane više telefonskih brojeva za jednog zakupca. Uvođenjem 
zasebnog entiteta TELEFON uklonjena je ta nepravilnost te je baza uspješno 
dovedena do četvrte normalne forme i Boyce-Coddove normalne forme. Time su 
smanjene mogućnosti pojave redundantnih podataka i anomalija prilikom unosa, 
izmjene i brisanja podataka.

Nakon definiranja relacijske sheme izrađena je SQL implementacija baze podataka 
s primjerom testnih podataka. Također su razvijeni upiti koji 
pokrivaju najvažnije funkcionalne zahtjeve sustava, uključujući pregled 
zauzetosti skladišta, identifikaciju robe kojoj uskoro ističe rok trajanja, 
analizu iskorištenosti prostora prema vrsti robe, pronalaženje najvećih 
zakupaca te potpuni pregled svih polica i njihove pripadajuće robe.

Dobiveno rješenje omogućuje učinkovito vođenje evidencije o skladišnom prostoru,
zakupcima i uskladištenoj robi te pruža kvalitetnu osnovu za daljnje proširenje 
sustava. U budućnosti bi se baza mogla nadograditi funkcionalnostima za 
automatsko slanje obavijesti zakupcima, evidenciju povijesti zakupa, 
praćenje slobodnih kapaciteta u stvarnom vremenu te integraciju s aplikacijama 
za upravljanje skladišnim poslovanjem.