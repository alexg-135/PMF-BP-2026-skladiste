SELECT
    POLICA.ID_police,
    ROBA.ID_roba,
    ROBA.napomena AS opis_robe,
    ROBA.istice  AS rok_upotrebe,
    ROBA.starost AS starost_godina,
    ZAKUPAC.ime,
    ZAKUPAC.prezime,
    (
        SELECT GROUP_CONCAT(VRSTAROBE_2.naziv ORDER BY VRSTAROBE_2.naziv SEPARATOR ', ')
        FROM JeVrstaRobe JeVrstaRobe_2
        
        JOIN VRSTAROBE VRSTAROBE_2 ON VRSTAROBE_2.ID_vrstarobe = JeVrstaRobe_2.vrstarobe_ID
        
        WHERE JeVrstaRobe_2.roba_ID = ROBA.ID_roba
    ) AS vrste_robe

FROM POLICA

JOIN ROBA ON ROBA.ID_roba = POLICA.roba_ID
JOIN ZAKUPAC ON ZAKUPAC.ID_oib  = ROBA.oib_ID

ORDER BY POLICA.ID_police ASC;