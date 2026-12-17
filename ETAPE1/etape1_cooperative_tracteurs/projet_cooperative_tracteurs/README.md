# Coopérative agricole – Gestion des locations de tracteurs

Projet de préparation à l'examen DSP6n – Décembre 2026.

## Technologies
- PHP avec Flight MVC (prévu à l'étape 5)
- SQLite
- SQL

## Progression
- [x] Étape 1 – Conception et base de données
- [ ] Étape 2 – Requêtes SQL : activité et bénéfices
- [ ] Étape 3 – Pannes et disponibilité
- [ ] Étape 4 – Salaires et pourcentages modifiables
- [ ] Étape 5 – Application web PHP Flight MVC

## Démarrage de la base (étape 1)
La base SQLite peut être créée avec le script `sql/01_schema.sql`, puis alimentée avec
`sql/02_seed.sql`.

Avec le client SQLite :
```bash
sqlite3 database/cooperative.db < sql/01_schema.sql
sqlite3 database/cooperative.db < sql/02_seed.sql
```

Les dates de démonstration couvrent trois jours : du 14 au 16 décembre 2026.

## Arborescence
- `database/` : emplacement de la base SQLite générée
- `sql/` : scripts SQL versionnés
- `docs/` : documentation de conception
- `public/` : futur point d'entrée web
- `app/Controllers/` : futurs contrôleurs
- `app/Models/` : futurs modèles et accès aux données
- `app/Views/` : futures vues
- `captures/` : captures d'écran à ajouter
- `tests/` : tests à ajouter aux étapes suivantes

Le journal de travail est conservé à la racine.
