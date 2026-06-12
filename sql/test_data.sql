USE skladiste;

INSERT INTO ZAKUPAC (ID_oib, ime, prezime, datum_rodenja, adresa, email) VALUES
(12345678901, 'Ana',      'Horvat',    '1985-03-14', 'Ilica 12, Zagreb',           'ana.horvat@gmail.com'),
(23456789012, 'Ivan',     'Kovacic',   '1990-07-22', 'Maksimirska 45, Zagreb',     'ivan.kovacic@yahoo.com'),
(34567890123, 'Maja',     'Novak',     '1978-11-05', 'Vukovarska 88, Split',       'maja.novak@net.hr'),
(45678901234, 'Tomislav', 'Peric',     '1995-01-30', 'Trg bana 3, Osijek',         'tomislav.peric@outlook.com'),
(56789012345, 'Lucija',   'Blazevic',  '1988-09-18', 'Ribarska 7, Rijeka',         'lucija.blazevic@gmail.com'),
(67890123456, 'Marko',    'Simic',     '1972-04-25', 'Zvonimirova 22, Zadar',      'marko.simic@inet.hr'),
(78901234567, 'Petra',    'Juric',     '1999-12-01', 'Frankopanska 5, Varazdin',   'petra.juric@hotmail.com'),
(89012345678, 'Josip',    'Maric',     '1965-06-10', 'Draskoviceva 9, Zagreb',     'josip.maric@gmail.com'),
(90123456789, 'Ivana',    'Knezevic',  '1993-08-27', 'Senoina 14, Slavonski Brod', 'ivana.knezevic@yahoo.com'),
(11223344556, 'Domagoj',  'Vidovic',   '1981-02-16', 'Heinzelova 30, Zagreb',      'domagoj.vidovic@net.hr');

INSERT INTO TELEFON (ID_broj_telefona, oib_ID) VALUES
('+385911234567', 12345678901),
('+385921234567', 12345678901),
('+385912345678', 23456789012),
('+385923456789', 34567890123),
('+385934567890', 45678901234),
('+385945678901', 56789012345),
('+385956789012', 56789012345),
('+385967890123', 67890123456),
('+385978901234', 78901234567),
('+385989012345', 89012345678),
('+385990123456', 89012345678),
('+385901234567', 90123456789),
('+385911122334', 11223344556);

INSERT INTO VRSTAROBE (ID_vrstarobe, naziv, napomena) VALUES
(1, 'Elektronika',    'Osjetljivo na vlagu i staticki elektricitet'),
(2, 'Namjestaj',      'Kabasta roba, potreban vilicar'),
(3, 'Prehrambeno',    'Kontrola temperature obvezna'),
(4, 'Odjeca',         'Cuvati odvojeno od vlage'),
(5, 'Alat i strojevi','Teska roba, max 500 kg/polica'),
(6, 'Dokumentacija',  'Povjerljivi materijali, zasticen pristup');

INSERT INTO ROBA (ID_roba, oib_ID, starost, istice, napomena) VALUES
(101, 12345678901, 2, '2026-12-31', 'Laptop racunala - serija A'),
(102, 12345678901, 1, '2027-06-30', 'Monitori 24 inca'),
(103, 23456789012, 5, '2025-09-15', 'Kauci i fotelje'),
(104, 34567890123, 0, '2026-03-01', 'Zamrznuta riba - paleta'),
(105, 45678901234, 3, '2026-07-20', 'Zimske jakne - velicine S-XL'),
(106, 56789012345, 4, '2025-11-30', 'Busilice i odvijaci - set'),
(107, 67890123456, 1, '2028-01-01', 'Ugovori 2024. - arhiva'),
(108, 78901234567, 2, '2027-03-15', 'Pametni telefoni - serija B'),
(109, 89012345678, 6, '2025-07-01', 'Blagovaonski stolovi'),
(110, 90123456789, 0, '2026-10-10', 'Konzervirano voce - paleta'),
(111, 11223344556, 1, '2027-09-01', 'Ljetne majice - velicine M-XXL'),
(112, 12345678901, 3, '2026-05-31', 'Elektricni alati - set premium');

INSERT INTO POLICA (ID_police, roba_ID) VALUES
(1001, 101),
(1002, 102),
(1003, 103),
(1004, 104),
(1005, 105),
(1006, 106),
(1007, 107),
(1008, 108),
(1009, 109),
(1010, 110),
(1011, 111),
(1012, 112);

INSERT INTO JeVrstaRobe (roba_ID, vrstarobe_ID) VALUES
(101, 1),
(102, 1),
(103, 2),
(104, 3),
(105, 4),
(106, 5),
(107, 6),
(108, 1),
(109, 2),
(110, 3),
(111, 4),
(112, 5),
(112, 1),
(106, 1);