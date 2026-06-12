SELECT 
    ROBA.ID_roba,
    ROBA.napomena AS opis_robe,
    ROBA.istice AS datum_isteka,
    ZAKUPAC.ime,
    ZAKUPAC.prezime,
    ZAKUPAC.email
FROM ROBA 

JOIN ZAKUPAC ON ZAKUPAC.ID_oib = ROBA.oib_ID 

WHERE 
    ROBA.istice BETWEEN CURDATE() AND CURDATE() + INTERVAL 30 DAY 
    OR 
    ROBA.istice < CURDATE() 
    
ORDER BY ROBA.istice ASC; 