# Étape 1 – Conception de la base de données

## Règles métier retenues
1. Une intervention concerne une seule parcelle et possède un début, une fin, une recette et une consommation de gasoil.
2. Une parcelle appartient au référentiel des parcelles et possède une surface en hectares.
3. Pour une journée donnée, un tracteur est affecté à un seul chauffeur. Toutes les interventions de ce tracteur ce jour-là utilisent cette affectation.
4. Un chauffeur ne peut être affecté qu'à un seul tracteur par jour. Cette contrainte traduit la règle « un chauffeur change de tracteur d'un jour à l'autre, mais pas en cours de journée ».
5. Une panne est représentée par une période avec une date de début et une date de fin.
6. Le seuil de recette minimum est défini par tracteur.
7. Les taux de salaire sont historisés avec une date d'effet. Les taux applicables à une journée sont donc retrouvables après une modification ultérieure.

## Tables
- `tracteurs` : tracteurs et seuil de recette minimum.
- `chauffeurs` : chauffeurs.
- `parcelles` : parcelles et surfaces.
- `affectations_journalieres` : affectation tracteur/chauffeur pour une journée.
- `interventions` : interventions réalisées pendant cette affectation.
- `pannes_tracteurs` : périodes d'indisponibilité des tracteurs.
- `versions_taux_salaire` : historique des taux de rémunération.
- `salaires_journaliers_chauffeurs` : photographie du calcul journalier (taux et montant appliqués), prévue pour conserver les anciens résultats.

## Relations principales
- Un tracteur possède plusieurs affectations journalières.
- Un chauffeur possède plusieurs affectations journalières.
- Une affectation journalière regroupe plusieurs interventions.
- Une parcelle peut être concernée par plusieurs interventions.
- Un tracteur peut connaître plusieurs périodes de panne.
- Une version de taux peut servir au calcul de plusieurs salaires journaliers.

## Hypothèses à confirmer
- Les montants recette et gasoil sont exprimés dans la même devise (à préciser par le groupe).
- Une intervention ne traverse pas minuit ; si le sujet exige des interventions de nuit, la règle devra être adaptée.
- Les dates de panne sont inclusives pour les contrôles de disponibilité.
- Les trois chauffeurs de démonstration sont distincts et chacun ne conduit qu'un tracteur par jour.
