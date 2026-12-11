CREATE DATABASE IF NOT EXISTS carpooling_db;
USE carpooling_db;

CREATE TABLE IF NOT EXISTS Auto (
    targa VARCHAR(10) PRIMARY KEY,
    cilindrata INT NOT NULL,
    marca VARCHAR(50) NOT NULL,
    modello VARCHAR(50) NOT NULL,
    climatizzata BOOLEAN NOT NULL DEFAULT TRUE,
    immatricolazione YEAR NOT NULL
) ENGINE = InnoDB;

CREATE TABLE IF NOT EXISTS Autista (
    numPatente VARCHAR(20) PRIMARY KEY,
    scadenza DATE NOT NULL,
    cognome VARCHAR(50) NOT NULL,
    nome VARCHAR(50) NOT NULL,
    tel VARCHAR(20) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    foto VARCHAR(255),
    targa_auto VARCHAR(10) NOT NULL UNIQUE,
    FOREIGN KEY (targa_auto) REFERENCES Auto(targa)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
) ENGINE = InnoDB;

CREATE INDEX idx_viaggio_tratta_data_ora
    ON Viaggio (cPart, cArr, dataP, oraP);

DELETE FROM X
WHERE condizione;

TRUNCATE TABLE X;

DROP TABLE X;