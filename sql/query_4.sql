SELECT
    ZAKUPAC.ID_oib,
    ZAKUPAC.ime,
    ZAKUPAC.prezime,
    ZAKUPAC.email,
    COUNT(POLICA.ID_police) AS broj_polica
FROM ZAKUPAC

JOIN ROBA ON ROBA.oib_ID  = ZAKUPAC.ID_oib
JOIN POLICA ON POLICA.roba_ID = ROBA.ID_roba

GROUP BY ZAKUPAC.ID_oib, ZAKUPAC.ime, ZAKUPAC.prezime, ZAKUPAC.email

HAVING COUNT(POLICA.ID_police) > (
    SELECT AVG(broj_po_zakupcu)
    FROM (
        SELECT COUNT(POLICA_2.ID_police) AS broj_po_zakupcu
        FROM ZAKUPAC ZAKUPAC_2

        JOIN ROBA ROBA_2   ON ROBA_2.oib_ID  = ZAKUPAC_2.ID_oib
        JOIN POLICA POLICA_2 ON POLICA_2.roba_ID = ROBA_2.ID_roba
        
        GROUP BY ZAKUPAC_2.ID_oib
    ) AS prosjek_sub
)

ORDER BY broj_polica DESC;