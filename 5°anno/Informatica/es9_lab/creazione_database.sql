CREATE DATABASE IF NOT EXISTS libri_usati;
USE libri_usati;

CREATE TABLE Libro (
    idLibro INT AUTO_INCREMENT PRIMARY KEY,
    ISBN INT NOT NULL,
    titolo VARCHAR(50) NOT NULL,
    autore VARCHAR(50) NOT NULL,
    prezzo DOUBLE NOT NULL,
    approvato BOOLEAN NOT NULL
    ) ENGINE = INNODB;
    
CREATE TABLE Studente (
    idStudente INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(50) NOT NULL,
    cognome VARCHAR(50) NOT NULL,
    email VARCHAR(50) NOT NULL,
    tel INT NOT NULL
    ) ENGINE = INNODB;
    
CREATE TABLE Copia_Fisica (
    idCopiaFisica INT AUTO_INCREMENT PRIMARY KEY,
    idLibro INT NOT NULL,
    FOREIGN KEY (idLibro) REFERENCES Libro(idLibro)
    	ON DELETE CASCADE
    	ON UPDATE CASCADE,
    idStudente INT NOT NULL,
    FOREIGN KEY (idStudente) REFERENCES Studente(idStudente)
    	ON DELETE CASCADE
    	ON UPDATE CASCADE,
    stato VARCHAR(50) NOT NULL,
    prezzo DOUBLE NOT NULL,
    dataDisp DATE NOT NULL
    ) ENGINE = INNODB;
    
CREATE TABLE Transazioni (
    idTransazioni INT AUTO_INCREMENT PRIMARY KEY,
    idStudente INT NOT NULL,
    FOREIGN KEY (idStudente) REFERENCES Studente(idStudente)
    	ON DELETE CASCADE
    	ON UPDATE CASCADE,
    idCopiaFisica INT NOT NULL,
    FOREIGN KEY (idCopiaFisica) REFERENCES Copia_Fisica(idCopiaFisica)
    	ON DELETE CASCADE
    	ON UPDATE CASCADE,
    dataPrenotazione DATE NOT NULL,
    dataChiusura DATE NOT NULL,
    stato VARCHAR(50) NOT NULL
    ) ENGINE = INNODB;
    
CREATE TABLE Richiede (
    idRichiede INT AUTO_INCREMENT PRIMARY KEY,
    idLibro INT NOT NULL,
    FOREIGN KEY (idLibro) REFERENCES Libro(idLibro)
    	ON DELETE CASCADE
    	ON UPDATE CASCADE,
    idStudente INT NOT NULL,
    FOREIGN KEY (idStudente) REFERENCES Studente(idStudente)
    	ON DELETE CASCADE
    	ON UPDATE CASCADE,
    dataRichiesta DATE NOT NULL,
    stato VARCHAR(50) NOT NULL,
    notificato BOOLEAN NOT NULL
	) ENGINE = INNODB;
    
CREATE TABLE Classe (
    idClasse INT AUTO_INCREMENT PRIMARY KEY,
    annoScolastico VARCHAR(10) NOT NULL,
    sezione VARCHAR(5) NOT NULL,
    indirizzo VARCHAR(50) NOT NULL
    ) ENGINE = INNODB;
    
CREATE TABLE Frequenta (
    idFrequenta INT AUTO_INCREMENT PRIMARY KEY,
    idStudente INT NOT NULL,
    FOREIGN KEY (idStudente) REFERENCES Studente(idStudente)
    	ON DELETE CASCADE
    	ON UPDATE CASCADE,
    idClasse INT NOT NULL,
    FOREIGN KEY (idClasse) REFERENCES Classe(idClasse)
    	ON DELETE CASCADE
    	ON UPDATE CASCADE
    ) ENGINE = INNODB;
    
CREATE TABLE Docente (
    idDocente INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(50) NOT NULL,
    cognome VARCHAR(50) NOT NULL,
    email VARCHAR(50) NOT NULL
    ) ENGINE = INNODB;
    
CREATE TABLE Approvazione (
    idApprovazione INT AUTO_INCREMENT PRIMARY KEY,
	idDocente INT NOT NULL,
    FOREIGN KEY (idDocente) REFERENCES Docente(idDocente)
    	ON DELETE CASCADE
    	ON UPDATE CASCADE,
    idLibro INT NOT NULL,
    FOREIGN KEY (idLibro) REFERENCES Libro(idLibro)
    	ON DELETE CASCADE
    	ON UPDATE CASCADE,
    idClasse INT NOT NULL,
    FOREIGN KEY (idClasse) REFERENCES Classe(idClasse)
    	ON DELETE CASCADE
    	ON UPDATE CASCADE
    ) ENGINE = INNODB;
    
CREATE TABLE Insegna (
    idInsegna INT AUTO_INCREMENT PRIMARY KEY,
    idDocente INT NOT NULL,
    FOREIGN KEY (idDocente) REFERENCES Docente(idDocente)
    	ON DELETE CASCADE
    	ON UPDATE CASCADE,
    idClasse INT NOT NULL,
    FOREIGN KEY (idClasse) REFERENCES Classe(idClasse)
    	ON DELETE CASCADE
    	ON UPDATE CASCADE,
    materia VARCHAR(50) NOT NULL
    ) ENGINE = INNODB;