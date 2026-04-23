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

*

## Baza podataka - zahtjev

Potrebno je osmisliti i realizirati bazu podataka koja može učinkovito poslužiti za potrebe skladišnog prostora. U fazi analize, utvrđeno je da skladište raspolaže s odredbenom količinom polica na kojima se može skladištiti materijal. Svaka polica je označena šifrom i pojedina roba može zauzeti jednu ili više polica.

Skladišni prostor se iznajmljuje i skladište vodi evidenciju o svom prostoru (zauzetosti), vrsti robe koja je uskladištena, starosti i roku upotrebe (za kvarljivu robu). Na kraju svakog tjedna se radi pregled podataka i provjerava da li postoji roba kojoj ističe rok u slijedećih mjesec dana — u slušaju da postoji — mora se poslati obavijest zakupcu police s informacijom da se robi bliži istek roka upotrebe i da ju mora preuzeti u slijedećih mjesec dana. Također postoji evidencija zakupaca prostora (kojima skladište iznajmljuje police) gdje su uneseni osnovni podaci 0 njima (naziv, adresa, kontakt podaci, ...) i ukupan broj polica koje su dosad iznajmili. Osnovni zahtjevi korisnika su slijedeći:

- omogućiti uvid u postojeće stanje: zauzetost i raspoloživost prostora
- omogućiti pregled uskladištene robe kojoj uskoro istječe rok upotrebe — i kojem zakupcu roba pripada
- zakup prostora (polica) u skladištu

## Analiza baze podataka: Skladište

*