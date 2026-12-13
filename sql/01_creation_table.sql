-- Table des prêts (compatible PostgreSQL et SQLite)
-- Données : data/processed/prets.csv (produit par le notebook)

DROP TABLE IF EXISTS prets;

CREATE TABLE prets (
    id_pret                   INTEGER PRIMARY KEY,
    age                       INTEGER,
    revenu_annuel             NUMERIC(12, 2),
    logement                  VARCHAR(30),
    anciennete_emploi         NUMERIC(5, 1),
    objet_pret                VARCHAR(40),
    note_pret                 CHAR(1),
    montant                   NUMERIC(12, 2),
    taux_interet              NUMERIC(5, 2),
    defaut                    INTEGER,          -- 1 = le prêt a fait défaut
    part_revenu               NUMERIC(4, 2),
    defaut_passe              VARCHAR(3),
    historique_credit_annees  INTEGER,
    tranche_revenu            VARCHAR(10),
    tranche_part_revenu       VARCHAR(10),
    proba_defaut              NUMERIC(6, 4),    -- score du modèle
    classe_risque             CHAR(1)           -- A (faible) à E (élevé)
);

-- PostgreSQL :
-- \copy prets FROM 'data/processed/prets.csv' WITH (FORMAT csv, HEADER true);
