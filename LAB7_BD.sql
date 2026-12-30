USE universite;
CREATE TABLE comptes (
    id_compte INT PRIMARY KEY AUTO_INCREMENT,
    titulaire VARCHAR(100) NOT NULL,
    solde DECIMAL(10, 2) NOT NULL
);

INSERT INTO comptes (titulaire, solde) VALUES 
('Compte A', 500.00),
('Compte B', 200.00);
START TRANSACTION;

UPDATE comptes SET solde = solde - 100 WHERE id_compte = 1;
UPDATE comptes SET solde = solde + 100 WHERE id_compte = 2;

COMMIT;
SELECT * FROM comptes;
START TRANSACTION;

UPDATE comptes SET solde = solde - 100 WHERE id_compte = 1;
UPDATE comptes SET solde = solde + 100 WHERE id_compte = 2;

ROLLBACK;
SELECT * FROM comptes;

CREATE TABLE commandes (
    id_commande INT PRIMARY KEY AUTO_INCREMENT,
    id_client INT NOT NULL,
    montant DECIMAL(10, 2) NOT NULL
);

CREATE TABLE stock (
    id_produit INT PRIMARY KEY,
    quantite INT NOT NULL,
    CHECK (quantite >= 0)
);
INSERT INTO stock (id_produit, quantite) VALUES (10, 0);
START TRANSACTION;

INSERT INTO commandes (id_client, montant) VALUES (1, 500);

UPDATE stock SET quantite = quantite - 1 WHERE id_produit = 10;

ROLLBACK;
SELECT * FROM commandes;
SELECT * FROM stock;
CREATE TABLE clients (
    id INT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    dernier_achat DATETIME NULL
);

INSERT INTO clients (id, nom) VALUES (1, 'Alice');

START TRANSACTION;
SELECT COUNT(*) INTO @v_count FROM clients WHERE id = 99;
SELECT @v_count;

SET SESSION TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;
START TRANSACTION;
SELECT solde FROM comptes WHERE id_compte = 1;
START TRANSACTION;
UPDATE comptes SET solde = 999.00 WHERE id_compte = 1;
SELECT solde FROM comptes WHERE id_compte = 1;

SET SESSION TRANSACTION ISOLATION LEVEL READ COMMITTED;
START TRANSACTION;
SELECT * FROM commandes WHERE montant > 100;
START TRANSACTION;
INSERT INTO commandes (id_client, montant) VALUES (1, 300.00);
COMMIT;

COMMIT;

START TRANSACTION;
UPDATE comptes SET solde = solde - 10 
WHERE id_compte = 1;
 START TRANSACTION;
UPDATE comptes SET solde = solde + 10 WHERE id_compte = 2;

START TRANSACTION;

UPDATE comptes SET solde = solde + 50 WHERE id_compte = 1;
SAVEPOINT sp1;
UPDATE comptes SET solde = solde - 999 WHERE id_compte = 2;
ROLLBACK TO SAVEPOINT sp1;
COMMIT;
SELECT * FROM comptes;
-- Utilisateur pour l'application web
CREATE USER 'app_user'@'localhost' IDENTIFIED BY 'MotDePasseFort1!';

-- Utilisateur pour les rapports (lecture seule)
CREATE USER 'report_user'@'localhost' IDENTIFIED BY 'MotDePasseFort2!';
CREATE ROLE 'role_lecteur', 'role_ecrivain';
GRANT 'role_lecteur' TO 'report_user'@'localhost';
GRANT 'role_ecrivain' TO 'app_user'@'localhost';
SET DEFAULT ROLE ALL TO 
    'report_user'@'localhost',
    'app_user'@'localhost';
    SHOW GRANTS FOR 'report_user'@'localhost';
SHOW GRANTS FOR 'app_user'@'localhost';