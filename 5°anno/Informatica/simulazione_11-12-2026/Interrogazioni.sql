a)
SELECT
    au.numPatente,
    au.cognome AS cognome_autista,
    au.nome AS nome_autista,
    au.tel AS telefono_autista,
    au.email AS email_autista,
    a.targa,
    a.marca,
    a.modello,
    a.climatizzata,
    v.cPart,
    v.cArr,
    v.dataP,
    v.oraP,
    v.costoU,
    v.postiDisp
FROM Viaggio AS v
JOIN Autista AS au
    ON au.numPatente = v.id_autista
JOIN Auto AS a
    ON a.targa = au.targa_auto
WHERE v.cPart = 'Milano'
  AND v.cArr = 'Roma'
  AND v.dataP = '2026-12-15'
  AND v.postiDisp > 0
ORDER BY v.oraP ASC;


b)
SELECT
    p.nome AS nome_passeggero,
    p.cognome AS cognome_passeggero,
    p.email AS email_passeggero,
    pr.codPr AS codice_prenotazione,
    v.cPart,
    v.cArr,
    v.dataP,
    v.oraP,
    v.ritrovo,
    v.costoU,
    au.nome AS nome_autista,
    au.cognome AS cognome_autista,
    au.tel AS telefono_autista,
    au.email AS email_autista,
    a.marca,
    a.modello,
    a.targa
FROM Prenotazione AS pr
JOIN Passeggero AS p
    ON p.numCI = pr.CI_pass
JOIN Viaggio AS v
    ON v.codV = pr.id_Viaggio
JOIN Autista AS au
    ON au.numPatente = v.id_autista
JOIN Auto AS a
    ON a.targa = au.targa_auto
WHERE pr.codPr = 1
  AND pr.accettata = TRUE;


c)
SELECT
    p.numCI,
    p.cognome,
    p.nome,
    p.tel,
    p.email,
    AVG(e.voto) AS voto_medio,
    COUNT(e.voto) AS numero_feedback
FROM Prenotazione AS pr
JOIN Passeggero AS p
    ON p.numCI = pr.CI_pass
LEFT JOIN Esprime AS e
    ON e.id_passeggero = p.numCI
WHERE pr.id_Viaggio = 1
  AND pr.accettata = TRUE
GROUP BY
    p.numCI,
    p.cognome,
    p.nome,
    p.tel,
    p.email
HAVING AVG(e.voto) > 4.0
ORDER BY voto_medio DESC;