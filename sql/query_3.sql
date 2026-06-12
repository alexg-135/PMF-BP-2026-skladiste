SELECT    
    VRSTAROBE.ID_vrstarobe,
    VRSTAROBE.naziv AS vrsta_robe,
    COUNT(DISTINCT ROBA.ID_roba) AS broj_artikala,
    COUNT(POLICA.ID_police) AS broj_polica
FROM VRSTAROBE

JOIN JeVrstaRobe ON JeVrstaRobe.vrstarobe_ID = VRSTAROBE.ID_vrstarobe
JOIN ROBA ON ROBA.ID_roba = JeVrstaRobe.roba_ID
LEFT JOIN POLICA ON POLICA.roba_ID = ROBA.ID_roba

GROUP BY VRSTAROBE.ID_vrstarobe, VRSTAROBE.naziv

ORDER BY broj_polica DESC;