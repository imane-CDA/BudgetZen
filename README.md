# 💰 BudgetZen

BudgetZen est une application iOS de gestion de budget personnel développée en SwiftUI dans le cadre du Advanced Apple Foundation Program.

L’application permet de suivre ses revenus et ses dépenses à travers une interface simple, claire et entièrement locale (sans base de données ni API).

---

## Aperçu de l'application


### Tableau de bord

<img src="BudgetZen/ScreensShot/Accueil.png" width="300"/>


### Liste des transactions

<img src="BudgetZen/ScreensShot/Transactions.png" width="300"/>


### Ajouter une transaction

<img src="BudgetZen/ScreensShot/Ajouter.png" width="300"/>


### Rechercher une transaction avec filtres

<img src="BudgetZen/ScreensShot/recherches+filtres.png" width="300"/>


### Statistiques

<img src="BudgetZen/ScreensShot/Statistiques.png" width="300"/>


---

## Objectif du projet

Développer une application iOS simple permettant de pratiquer :

- Swift
- SwiftUI
- Struct & fonctions
- Tableaux (arrays)
- Conditions & boucles
- Logique algorithmique
- Navigation multi-écrans
- Intégration de maquettes Figma

---

## Fonctionnalités

### 1. Tableau de bord

- Solde actuel (Revenus - Dépenses)
- Total des revenus
- Total des dépenses
- Nombre total de transactions
- Message automatique selon le solde :
  - positif → “Votre budget est positif”
  - égal à 0 → “Votre budget est équilibré”
  - négatif → “Attention, vos dépenses dépassent vos revenus”

---

### 2. Liste des transactions

- Affichage de toutes les transactions
- Chaque transaction contient :
  - titre
  - montant
  - catégorie
  - type (revenu / dépense)
  - date
- Différenciation visuelle :
  - 🟢 revenus
  - 🔴 dépenses

---

### 3. Ajouter une transaction

Formulaire avec :

- titre
- montant
- catégorie
- type (revenu / dépense)
- date

Validation :

- titre non vide
- montant > 0
- catégorie non vide
- type sélectionné
- date obligatoire

---

### 4. Recherche

- Recherche par titre
- Insensible à la casse
- Mise à jour dynamique de la liste

---

### 5. Filtres

Filtres disponibles :

- Toutes
- Revenus
- Dépenses

✔ Recherche + filtre combinables

---

### 6. Statistiques

Calculs automatiques :

- nombre total de transactions
- nombre de revenus
- nombre de dépenses
- total revenus
- total dépenses
- solde
- plus grand revenu
- plus grande dépense
- moyenne des dépenses
- catégorie la plus utilisée

---

### 7. Messages de conseil

Messages dynamiques selon les données :

- solde positif → bonne gestion
- dépenses élevées → réduire les dépenses
- aucune transaction → commencer à ajouter
- dépenses > revenus → alerte budget

---

## Navigation

Tab Bar :

- Accueil
- Transactions
- Ajouter
- Statistiques
- barre de recherche

---

## Design

- Revenus : vert 🟢
- Dépenses : rouge 🔴
- Dark mode
- Cartes simples et lisibles
- Interface mobile épurée
- Hiérarchie claire des titres

---

## Maquettes Figma

Les écrans suivants ont été conçus sur Figma :

- Accueil
- Transactions
- Ajout
- Recherche & filtres
- Statistiques

---

## Contraintes techniques

- ❌ Pas de backend
- ❌ Pas d’API
- ❌ Pas de base de données
- ✔ Données stockées uniquement en mémoire

---

## Améliorations possibles

- suppression de transactions
- tri par montant / date
- mode clair
- animations
- icônes par catégorie
- reset des données
- écran “À propos”

---

## Auteur

Projet réalisé dans le cadre du Advanced Apple Foundation Program.
