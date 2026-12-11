INSERT INTO Auto
    (targa, cilindrata, marca, modello, climatizzata, immatricolazione)
VALUES
    ('ZX987YT', 1400, 'Toyota', 'Yaris', TRUE, 2022);

INSERT INTO Autista
    (numPatente, scadenza, cognome, nome, tel, email, foto, targa_auto)
VALUES
    ('PAT004', '2030-06-30', 'Gallo', 'Anna', '3330001122', 'anna.gallo@email.it', 'gallo.jpg', 'ZX987YT');

UPDATE Auto
SET targa = 'ZX987YU'
WHERE targa = (
    SELECT targa_auto
    FROM Autista
    WHERE numPatente = 'PAT004'
);