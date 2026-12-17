PRAGMA foreign_keys = ON;

CREATE TABLE IF NOT EXISTS tracteurs (
    id INTEGER PRIMARY KEY,
    code_immatriculation TEXT NOT NULL UNIQUE,
    nom_tracteur TEXT NOT NULL,
    recette_minimale_journaliere REAL NOT NULL CHECK (recette_minimale_journaliere >= 0)
);

CREATE TABLE IF NOT EXISTS chauffeurs (
    id INTEGER PRIMARY KEY,
    nom_complet TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS parcelles (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL UNIQUE,
    surface_hectares REAL NOT NULL CHECK (surface_hectares > 0)
);

-- Une affectation unique par tracteur et par jour.
-- L'unicité de (chauffeur_id, date_travail) empêche aussi un chauffeur
-- d'être affecté à deux tracteurs le même jour.
CREATE TABLE IF NOT EXISTS affectations_journalieres (
    id INTEGER PRIMARY KEY,
    date_travail TEXT NOT NULL, -- format ISO : YYYY-MM-DD
    tracteur_id INTEGER NOT NULL,
    chauffeur_id INTEGER NOT NULL,
    UNIQUE (date_travail, tracteur_id),
    UNIQUE (date_travail, chauffeur_id),
    FOREIGN KEY (tracteur_id) REFERENCES tracteurs(id),
    FOREIGN KEY (chauffeur_id) REFERENCES chauffeurs(id)
);

CREATE TABLE IF NOT EXISTS interventions (
    id INTEGER PRIMARY KEY,
    affectation_journaliere_id INTEGER NOT NULL,
    parcelle_id INTEGER NOT NULL,
    date_heure_debut TEXT NOT NULL, -- format ISO : YYYY-MM-DD HH:MM:SS
    date_heure_fin TEXT NOT NULL,
    montant_recette REAL NOT NULL CHECK (montant_recette >= 0),
    montant_gasoil REAL NOT NULL CHECK (montant_gasoil >= 0),
    CHECK (date_heure_fin > date_heure_debut),
    FOREIGN KEY (affectation_journaliere_id) REFERENCES affectations_journalieres(id),
    FOREIGN KEY (parcelle_id) REFERENCES parcelles(id)
);

CREATE TABLE IF NOT EXISTS pannes_tracteurs (
    id INTEGER PRIMARY KEY,
    tracteur_id INTEGER NOT NULL,
    date_debut TEXT NOT NULL,
    date_fin TEXT,
    description_panne TEXT,
    CHECK (date_fin IS NULL OR date_fin >= date_debut),
    FOREIGN KEY (tracteur_id) REFERENCES tracteurs(id)
);

-- Historisation des paramètres : une nouvelle modification crée une nouvelle ligne.
CREATE TABLE IF NOT EXISTS versions_taux_salaire (
    id INTEGER PRIMARY KEY,
    date_effet TEXT NOT NULL UNIQUE,
    taux_sous_seuil REAL NOT NULL CHECK (taux_sous_seuil >= 0 AND taux_sous_seuil <= 1),
    taux_seuil_atteint REAL NOT NULL CHECK (taux_seuil_atteint >= 0 AND taux_seuil_atteint <= 1),
    cree_le TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Photographie facultative du résultat calculé, pour figer les anciens salaires.
CREATE TABLE IF NOT EXISTS salaires_journaliers_chauffeurs (
    id INTEGER PRIMARY KEY,
    date_travail TEXT NOT NULL,
    chauffeur_id INTEGER NOT NULL,
    tracteur_id INTEGER NOT NULL,
    recette_journaliere REAL NOT NULL CHECK (recette_journaliere >= 0),
    seuil_recette_applique REAL NOT NULL CHECK (seuil_recette_applique >= 0),
    taux_applique REAL NOT NULL CHECK (taux_applique >= 0 AND taux_applique <= 1),
    montant_salaire REAL NOT NULL CHECK (montant_salaire >= 0),
    version_taux_id INTEGER NOT NULL,
    UNIQUE (date_travail, chauffeur_id),
    FOREIGN KEY (chauffeur_id) REFERENCES chauffeurs(id),
    FOREIGN KEY (tracteur_id) REFERENCES tracteurs(id),
    FOREIGN KEY (version_taux_id) REFERENCES versions_taux_salaire(id)
);

CREATE INDEX IF NOT EXISTS idx_affectations_date_travail
    ON affectations_journalieres(date_travail);
CREATE INDEX IF NOT EXISTS idx_interventions_affectation
    ON interventions(affectation_journaliere_id);
CREATE INDEX IF NOT EXISTS idx_pannes_tracteur_dates
    ON pannes_tracteurs(tracteur_id, date_debut, date_fin);
CREATE INDEX IF NOT EXISTS idx_taux_salaire_date_effet
    ON versions_taux_salaire(date_effet);
