# Journal de travail – TP Préparation Examen (sujet B : coopérative de tracteurs)


---

## 1. Identification du groupe

| Champ | Valeur |
|---|---|
| Promotion | DSP6 |
| Groupe (numéro ou nom) | groupe remontada|
| Lien du dépôt Git | https://github.com/Finaritra68/examen-20261216.git |
| SGBD choisi | SQLite  |
| Heure de début du TP |  |
| Heure de fin du TP |  |

### Membres du binôme

| Nom et prénom | Numéro d'étudiant | Adresse e-mail | Compte Git |
|---|---|---|---|
| Étudiant 1 |5070 | fifigege427@gmail.com| Finaritra68 |
| Étudiant 2 | 4874 | messidinou05@gmail.com | messidinou05-lgtm |


---

## 2. Répartition du travail

| Étape | Responsable (E1, E2 ou les deux) | Début | Fin | Terminée (oui, non, partielle) |
|---|---|---|---|---|
| 1. Conception et base de données | E1 |  7h 00| 7h 30 | Oui  |
| 2. Requêtes SQL : activité et bénéfices |  | | | Non |
| 3. Pannes et disponibilité |  | | | Non |
| 4. Salaire et pourcentages modifiables |  | | | Non |
| 5. Application web (3 pages) |  | | | Non |
| Bonus : interventions les plus rentables |  | | | Non |
| Bonus : taux de pannes mensuel |  | | | Non |

### Commits principaux

| Heure | Auteur | Message du commit | Étape concernée |
|---|---|---|---|
|  7h48| E1 | Initialisation de la structure et conception SQLite | Étape 1 |

---

## 3. Étape 1 – Conception et base de données

### 3.1 Tables identifiées

| Table | Rôle | Colonnes principales |
|---|---|---|
| `tracteurs` | Informations sur les tracteurs et seuil de recette | id, code_immatriculation, nom_tracteur, recette_minimale_journaliere |
| `chauffeurs` | Informations sur les chauffeurs | id, nom_complet |
| `parcelles` | Parcelles et surfaces | id, name, surface_hectares |
| `affectations_journalieres` | Affectation d'un chauffeur à un tracteur pour une journée | id, date_travail, tracteur_id, chauffeur_id |
| `interventions` | Travaux réalisés sur les parcelles | id, affectation_journaliere_id, parcelle_id, date_heure_debut, date_heure_fin, montant_recette, montant_gasoil |
| `pannes_tracteurs` | Périodes de panne | id, tracteur_id, date_debut, date_fin, description_panne |
| `versions_taux_salaire` | Historique des taux de rémunération | id, date_effet, taux_sous_seuil, taux_seuil_atteint |
| `salaires_journaliers_chauffeurs` | Photographie d'un salaire calculé | id, date_travail, chauffeur_id, tracteur_id, recette_journaliere, seuil_recette_applique, taux_applique, montant_salaire, version_taux_id |

### 3.2 Schéma (MLD)

```text
TRACTORS (id PK, code_immatriculation, nom_tracteur, recette_minimale_journaliere)
    1 ─── N DAILY_ASSIGNMENTS

DRIVERS (id PK, nom_complet)
    1 ─── N DAILY_ASSIGNMENTS

DAILY_ASSIGNMENTS (id PK, date_travail, tracteur_id FK, chauffeur_id FK)
    1 ─── N INTERVENTIONS

PLOTS (id PK, name, surface_hectares)
    1 ─── N INTERVENTIONS

TRACTORS
    1 ─── N TRACTOR_BREAKDOWNS

SALARY_RATE_VERSIONS
    1 ─── N DAILY_DRIVER_SALARIES

DRIVERS
    1 ─── N DAILY_DRIVER_SALARIES

TRACTORS
    1 ─── N DAILY_DRIVER_SALARIES
```

Contraintes d'unicité dans `affectations_journalieres` :
- `(date_travail, tracteur_id)` : un tracteur n'a qu'un chauffeur par jour.
- `(date_travail, chauffeur_id)` : un chauffeur n'est affecté qu'à un tracteur par jour.

### 3.3 Choix de conception à justifier

- Où est enregistré le couple chauffeur et tracteur pour une journée ?
  Réponse : dans `affectations_journalieres`, avec une ligne par couple tracteur/jour. Les contraintes `UNIQUE` empêchent un changement de chauffeur ou de tracteur en cours de journée.
- Comment est modélisée la panne (période avec date de début et date de fin) ?
  Réponse : dans `pannes_tracteurs`, avec `tracteur_id`, `date_debut` et `date_fin`. Une date de fin NULL peut représenter une panne toujours en cours.
- Où est stocké le montant de recette minimum par tracteur ?
  Réponse : dans `tracteurs.recette_minimale_journaliere`.
- Où sont stockés les pourcentages de salaire (6 % et 20 %) ?
  Réponse : dans `versions_taux_salaire`, avec une date d'effet. `salaires_journaliers_chauffeurs` permet de conserver le taux et le montant effectivement appliqués à un salaire déjà calculé.

### 3.4 Script de création et données de test

Fichiers du dépôt : `sql/01_schema.sql` et `sql/02_seed.sql`.

Le script de création utilise SQLite, active les clés étrangères et définit les contraintes de validation ainsi que les index utiles.

Jeu de données :
- 3 tracteurs ;
- 3 chauffeurs ;
- 4 parcelles ;
- 9 affectations journalières ;
- 10 interventions ;
- 3 jours couverts : 14, 15 et 16 décembre 2026 ;
- 1 version initiale des taux : 6 % et 20 %.

**Statut de l'étape 1 :** première conception et scripts de création/peuplement préparés. Le groupe doit encore exécuter les scripts dans son environnement et vérifier leur résultat avant de valider définitivement l'étape.

---

## 4. Étape 2 – Requêtes SQL : activité et bénéfices

 .

### Demande 1 – Liste par jour des tracteurs et du chauffeur (hectares, recette, gasoil)

```sql

```

Résultat obtenu :

```text

```

Difficultés rencontrées : .

### Demande 2 – Total du bénéfice par tracteur

```sql

```

Résultat obtenu : .

Vérification manuelle d'au moins un total : .

### Demande 3 – Total du bénéfice par jour

```sql

```

Résultat obtenu : .

---

## 5. Étape 3 – Pannes et disponibilité



### Demande 4 – Tracteurs disponibles à une date donnée

| Date testée | Tracteurs attendus | Tracteurs obtenus | Conforme |
|---|---|---|---|
|  | | | |
|  | | | |
|  | | | |

```sql

```

---

## 6. Étape 4 – Salaire des chauffeurs

 

### Demande 5 – Salaire journalier de chaque chauffeur

Règle : 20 % si recette journalière >= recette minimum du tracteur, 6 % sinon.

```sql

```

Résultat obtenu :  après exécution.

### Modification des pourcentages

Méthode prévue : historiser les taux dans `versions_taux_salaire` avec une date d'effet et enregistrer dans `salaires_journaliers_chauffeurs` le taux et le montant appliqués pour figer les anciens calculs.

Schéma de la table des pourcentages : `versions_taux_salaire` (voir `sql/01_schema.sql`).

Test réalisé avant/après modification : 

| Chauffeur | Jour | Salaire avant modification | Salaire après modification | Identique pour les anciens jours |
|---|---|---|---|---|
|  | | | | |

---

## 7. Étape 5 – Application web (PHP Flight MVC)


### 7.1 Structure du projet

| Élément | Fichier ou dossier |
|---|---|
| Fichier de routes |  |
| Contrôleurs | `app/Controllers/` |
| Modèles ou accès base de données | `app/Models/` |
| Vues | `app/Views/` |
| Configuration de la base |  |
| Point d'entrée public | `public/` |

### 7.2 Pages réalisées

| Page | Route | Contrôleur et méthode | Réalisée (oui, non, partielle) | Responsable |
|---|---|---|---|---|
| Saisie d'une intervention |  |  | Non |  |
| Liste par jour avec filtre sur la date |  |  | Non |  |
| Salaire journalier et modification des pourcentages |  |  | Non |  |

### 7.3 Captures d'écran

 

### 7.4 Fonctionnalités non terminées ou limites connues

- Application web non commencée.
- Les scripts SQL doivent être exécutés et testés dans l'environnement du groupe.

---

## 8. Bonus (si le temps le permet)

### Interventions les plus rentables par jour



### Taux de pannes par mois (en pourcentage, 22 jours de travail par mois)



---

## 9. Usage de l'IA

Consigner les prompts réellement utilisés par chaque membre du groupe. Ne pas inventer les heures, les auteurs ou les utilisations.

| N° | Heure | Étudiant | Outil | Prompt envoyé (copie intégrale) | Utilisation de la réponse |
|---|---|---|---|---|---|
| 1 | 7h 05 |  E1| ChatGPT |Commençons par étudier et préparer notre projet de gestion coopérative de tracteurs agricoles. Identifions les besoins du système, les différentes fonctionnalités, les informations à enregistrer et les règles de gestion à respecter. Organisons les données de manière logique pour éviter les erreurs et les doublons. Créons ensuite un MCD, un MLD et un MPD complets et cohérents, avec les relations entre les tables et leurs contraintes. Veillons à ce que la base de données soit simple à comprendre, bien structurée et adaptée aux prochaines étapes du projet. Explique les choix effectués, prépare les fichiers nécessaires et mets à jour le journal du projet pour garder une trace claire du travail réalisé.  |La réponse de ChatGPT nous a aidés à mieux organiser notre projet dès le départ, à identifier les besoins et les règles de gestion, puis à créer une base de données bien structurée avec ses différents modèles. Elle nous a aussi permis de préparer les fichiers nécessaires et de garder une trace du travail réalisé pour faciliter les prochaines étapes du développement.
### Exemple de réponse de l'IA corrigée ou rejetée



---

## 10. Bilan

### Fonctionnalités opérationnelles
- Première version du modèle relationnel conçue.
- Scripts SQLite de création et d'insertion préparés.

### Points bloquants restants
- Exécuter les scripts SQLite et vérifier les données.
- Réaliser les étapes 2 à 5.

### Apprentissages principaux (3 lignes maximum par étudiant)
- Étudiant 1 : J’ai appris à analyser les besoins d’un projet, à organiser les données et à concevoir une base de données claire et cohérente.
- Étudiant 2 : J’ai appris à utiliser l’IA pour améliorer la conception du projet, préparer les fichiers nécessaires et faciliter les prochaines étapes du développement.

### Déclaration

Nous déclarons que chaque membre du binôme peut expliquer l'ensemble du code et des requêtes rendus.

Signatures (noms) : Finaritra et Messi


