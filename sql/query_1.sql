SELECT
    ZAKUPAC.ID_oib,
    ZAKUPAC.ime,
    ZAKUPAC.prezime,
    ZAKUPAC.email,
    COUNT(POLICA.ID_police) AS broj_polica
FROM ZAKUPAC

JOIN ROBA ON ROBA.oib_ID = ZAKUPAC.ID_oib
JOIN POLICA ON POLICA.roba_ID = ROBA.ID_roba

GROUP BY ZAKUPAC.ID_oib, ZAKUPAC.ime, ZAKUPAC.prezime, ZAKUPAC.email

ORDER BY broj_polica DESC;
