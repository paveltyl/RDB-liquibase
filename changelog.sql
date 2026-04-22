--liquibase formatted sql

-- ================================================================
-- CS 1: Základní schéma
-- ================================================================
--changeset pavel:1-schema
CREATE TABLE Doctor (
    id_doctor  INT          NOT NULL,
    name       NVARCHAR(50) NOT NULL,
    CONSTRAINT PK_Doctor PRIMARY KEY (id_doctor)
);

CREATE TABLE Patient (
    id_patient INT          NOT NULL,
    name       NVARCHAR(50) NOT NULL,
    CONSTRAINT PK_Patient PRIMARY KEY (id_patient)
);

CREATE TABLE Drug (
    id_drug        INT          NOT NULL,
    trademark_drug NVARCHAR(50) NOT NULL,
    generic_drug   NVARCHAR(50) NOT NULL,
    CONSTRAINT PK_Drug PRIMARY KEY (id_drug)
);

CREATE TABLE Prescription (
    id_prescription INT      NOT NULL,
    id_patient      INT      NOT NULL,
    id_doctor       INT      NOT NULL,
    id_drug         INT      NOT NULL,
    date            DATETIME NOT NULL,
    CONSTRAINT PK_Prescription      PRIMARY KEY (id_prescription),
    CONSTRAINT FK_Prescription_Doctor  FOREIGN KEY (id_doctor)  REFERENCES Doctor(id_doctor),
    CONSTRAINT FK_Prescription_Patient FOREIGN KEY (id_patient) REFERENCES Patient(id_patient),
    CONSTRAINT FK_Prescription_Drug    FOREIGN KEY (id_drug)    REFERENCES Drug(id_drug)
);
--rollback DROP TABLE Prescription;
--rollback DROP TABLE Drug;
--rollback DROP TABLE Patient;
--rollback DROP TABLE Doctor;

-- ================================================================
-- CS 2: Počáteční data
-- ================================================================
--changeset pavel:2-data
INSERT INTO Doctor  (id_doctor,  name) VALUES (1, 'Novak');
INSERT INTO Doctor  (id_doctor,  name) VALUES (2, 'Svoboda');
INSERT INTO Doctor  (id_doctor,  name) VALUES (3, 'Horak');

INSERT INTO Patient (id_patient, name) VALUES (1, 'Kratochvil');
INSERT INTO Patient (id_patient, name) VALUES (2, 'Blaha');

INSERT INTO Drug (id_drug, trademark_drug, generic_drug) VALUES (1, 'Augmentin', 'Amoxicillin');
INSERT INTO Drug (id_drug, trademark_drug, generic_drug) VALUES (2, 'Brufen',    'Ibuprofen');
INSERT INTO Drug (id_drug, trademark_drug, generic_drug) VALUES (3, 'Concor',    'Bisoprolol');
INSERT INTO Drug (id_drug, trademark_drug, generic_drug) VALUES (4, 'Vigantol',  'Cholecalciferol');

INSERT INTO Prescription (id_prescription, id_patient, id_doctor, id_drug, date) VALUES (1, 1, 1, 2, '2026-01-10 09:00:00');
INSERT INTO Prescription (id_prescription, id_patient, id_doctor, id_drug, date) VALUES (2, 2, 2, 1, '2026-02-14 11:30:00');
--rollback DELETE FROM Prescription WHERE id_prescription IN (1, 2);
--rollback DELETE FROM Drug        WHERE id_drug         IN (1, 2, 3, 4);
--rollback DELETE FROM Patient     WHERE id_patient      IN (1, 2);
--rollback DELETE FROM Doctor      WHERE id_doctor       IN (1, 2, 3);

-- ================================================================
-- CS 3: Číselník kategorií léků + datová migrace
-- ================================================================
--changeset pavel:3-drug-category
CREATE TABLE DrugCategory (
    id_category INT         NOT NULL,
    name        VARCHAR(50) NOT NULL,
    CONSTRAINT PK_DrugCategory PRIMARY KEY (id_category)
);

INSERT INTO DrugCategory (id_category, name) VALUES (1, 'Antibiotics');
INSERT INTO DrugCategory (id_category, name) VALUES (2, 'Analgesics');
INSERT INTO DrugCategory (id_category, name) VALUES (3, 'Antihypertensives');
INSERT INTO DrugCategory (id_category, name) VALUES (4, 'Vitamins');

ALTER TABLE Drug ADD id_category INT;

UPDATE Drug SET id_category = 1 WHERE id_drug = 1;
UPDATE Drug SET id_category = 2 WHERE id_drug = 2;
UPDATE Drug SET id_category = 3 WHERE id_drug = 3;
UPDATE Drug SET id_category = 4 WHERE id_drug = 4;

ALTER TABLE Drug ADD CONSTRAINT FK_Drug_Category FOREIGN KEY (id_category) REFERENCES DrugCategory(id_category);
--rollback ALTER TABLE Drug DROP CONSTRAINT FK_Drug_Category;
--rollback ALTER TABLE Drug DROP COLUMN id_category;
--rollback DROP TABLE DrugCategory;

-- ================================================================
-- CS 4: Rozšíření jména na jméno + příjmení
-- ================================================================
--changeset pavel:4-split-names
ALTER TABLE Doctor ADD surname    NVARCHAR(50);
ALTER TABLE Doctor ADD first_name NVARCHAR(50);
UPDATE Doctor SET surname = name;

ALTER TABLE Patient ADD surname    NVARCHAR(50);
ALTER TABLE Patient ADD first_name NVARCHAR(50);
UPDATE Patient SET surname = name;
--rollback ALTER TABLE Patient DROP COLUMN first_name;
--rollback ALTER TABLE Patient DROP COLUMN surname;
--rollback ALTER TABLE Doctor  DROP COLUMN first_name;
--rollback ALTER TABLE Doctor  DROP COLUMN surname;

-- ================================================================
-- CS 5: Číselník stavů receptu + datová migrace
-- ================================================================
--changeset pavel:5-prescription-status
CREATE TABLE PrescriptionStatus (
    id_status   INT         NOT NULL,
    name        VARCHAR(20) NOT NULL,
    description VARCHAR(100),
    CONSTRAINT PK_PrescriptionStatus PRIMARY KEY (id_status)
);

INSERT INTO PrescriptionStatus (id_status, name, description) VALUES (1, 'ISSUED',    'Recept byl vystaven');
INSERT INTO PrescriptionStatus (id_status, name, description) VALUES (2, 'DISPENSED', 'Lék byl vydán v lékárně');
INSERT INTO PrescriptionStatus (id_status, name, description) VALUES (3, 'EXPIRED',   'Platnost receptu vypršela');
INSERT INTO PrescriptionStatus (id_status, name, description) VALUES (4, 'CANCELLED', 'Recept byl zrušen');

ALTER TABLE Prescription ADD id_status INT;
UPDATE Prescription SET id_status = 1;
ALTER TABLE Prescription ALTER COLUMN id_status INT NOT NULL;
ALTER TABLE Prescription ADD CONSTRAINT FK_Prescription_Status FOREIGN KEY (id_status) REFERENCES PrescriptionStatus(id_status);
--rollback ALTER TABLE Prescription DROP CONSTRAINT FK_Prescription_Status;
--rollback ALTER TABLE Prescription DROP COLUMN id_status;
--rollback DROP TABLE PrescriptionStatus;

-- ================================================================
-- CS 6: Tag verze v1.0
-- ================================================================
--changeset pavel:6-tag-v1.0 tagName:v1.0
SELECT 1;
