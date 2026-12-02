a)
SELECT DISTINCT
    l.ISBN,
    l.titolo,
    i.materia
FROM Studente s
JOIN Frequenta f ON s.idStudente = f.idStudente
JOIN Classe c ON f.idClasse = c.idClasse
JOIN Copia_Fisica cf ON cf.idStudente = s.idStudente
JOIN Libro l ON cf.idLibro = l.idLibro
JOIN Approvazione a ON a.idLibro = l.idLibro AND a.idClasse = c.idClasse
JOIN Insegna i ON i.idClasse = c.idClasse AND i.idDocente = a.idDocente
WHERE s.idStudente = 'S1045'
  AND c.sezione = '4A'
  AND c.annoScolastico = '2025/2026'
  AND l.approvato = TRUE
  AND cf.stato IN ('disponibile', 'in_vendita');


b)
SELECT
    l.ISBN,
    l.titolo,
    i.materia,
    COUNT(cf.idCopiaFisica) AS copie_disponibili
FROM Classe c
JOIN Approvazione a ON a.idClasse = c.idClasse
JOIN Libro l ON a.idLibro = l.idLibro
JOIN Insegna i ON i.idClasse = c.idClasse AND i.idDocente = a.idDocente
JOIN Copia_Fisica cf ON cf.idLibro = l.idLibro
WHERE c.sezione = '4A'
  AND c.annoScolastico = '2026/2027'
  AND l.approvato = TRUE
  AND cf.stato = 'disponibile'
  AND MONTH(cf.dataDisp) = 6
  AND YEAR(cf.dataDisp) = 2026
GROUP BY l.idLibro, l.ISBN, l.titolo, i.materia
HAVING COUNT(cf.idCopiaFisica) >= 3;


c)
SELECT
    s.idStudente,
    s.nome,
    s.cognome,
    s.email,
    r.dataRichiesta,
    r.stato
FROM Richiede r
JOIN Libro l ON r.idLibro = l.idLibro
JOIN Studente s ON r.idStudente = s.idStudente
WHERE l.ISBN = '9788808123456'
  AND r.notificato = FALSE
ORDER BY r.dataRichiesta ASC, r.idRichiede ASC;


d)
SELECT
    s.idStudente,
    CONCAT(s.cognome, ' ', s.nome) AS nominativo,
    CONCAT(c.annoScolastico, ' - ', c.sezione) AS classe,
    COUNT(t.idTransazioni) AS libri_venduti,
    SUM(cf.prezzo) AS incasso_complessivo
FROM Transazioni t
JOIN Copia_Fisica cf ON t.idCopiaFisica = cf.idCopiaFisica
JOIN Studente s ON cf.idStudente = s.idStudente
LEFT JOIN Frequenta f ON s.idStudente = f.idStudente
LEFT JOIN Classe c ON f.idClasse = c.idClasse
WHERE t.stato IN ('conclusa', 'completata')
  AND YEAR(t.dataChiusura) = YEAR(CURDATE())
GROUP BY s.idStudente, s.cognome, s.nome, c.annoScolastico, c.sezione
HAVING COUNT(t.idTransazioni) >= 2
ORDER BY incasso_complessivo DESC;