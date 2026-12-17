PRAGMA foreign_keys = ON;

INSERT INTO tracteurs (id, code_immatriculation, nom_tracteur, recette_minimale_journaliere) VALUES
(1, 'TR-001', 'Tracteur Massey Ferguson', 150000),
(2, 'TR-002', 'Tracteur John Deere', 180000),
(3, 'TR-003', 'Tracteur New Holland', 160000);

INSERT INTO chauffeurs (id, nom_complet) VALUES
(1, 'Jean Rakoto'),
(2, 'Marie Rasoanaivo'),
(3, 'Paul Andria');

INSERT INTO parcelles (id, name, surface_hectares) VALUES
(1, 'Parcelle d''Antanety', 2.5),
(2, 'Parcelle de Vinaninkarena', 3.2),
(3, 'Parcelle d''Ambohimena', 1.8),
(4, 'Parcelle d''Andranomanelatra', 4.1);

INSERT INTO affectations_journalieres (id, date_travail, tracteur_id, chauffeur_id) VALUES
(1, '2026-12-14', 1, 1),
(2, '2026-12-14', 2, 2),
(3, '2026-12-14', 3, 3),
(4, '2026-12-15', 1, 2),
(5, '2026-12-15', 2, 3),
(6, '2026-12-15', 3, 1),
(7, '2026-12-16', 1, 3),
(8, '2026-12-16', 2, 1),
(9, '2026-12-16', 3, 2);

INSERT INTO interventions
(id, affectation_journaliere_id, parcelle_id, date_heure_debut, date_heure_fin, montant_recette, montant_gasoil)
VALUES
(1, 1, 1, '2026-12-14 07:00:00', '2026-12-14 10:00:00', 95000, 22000),
(2, 1, 2, '2026-12-14 10:30:00', '2026-12-14 15:00:00', 85000, 26000),
(3, 2, 2, '2026-12-14 07:30:00', '2026-12-14 12:00:00', 120000, 30000),
(4, 3, 3, '2026-12-14 08:00:00', '2026-12-14 11:00:00', 70000, 18000),
(5, 4, 4, '2026-12-15 07:00:00', '2026-12-15 12:00:00', 175000, 42000),
(6, 5, 1, '2026-12-15 07:30:00', '2026-12-15 11:30:00', 110000, 28000),
(7, 6, 2, '2026-12-15 08:00:00', '2026-12-15 13:00:00', 165000, 39000),
(8, 7, 3, '2026-12-16 07:00:00', '2026-12-16 10:30:00', 90000, 24000),
(9, 8, 4, '2026-12-16 07:30:00', '2026-12-16 12:30:00', 190000, 45000),
(10, 9, 1, '2026-12-16 08:00:00', '2026-12-16 11:00:00', 80000, 20000);

INSERT INTO versions_taux_salaire
(id, date_effet, taux_sous_seuil, taux_seuil_atteint)
VALUES
(1, '2026-01-01', 0.06, 0.20);
