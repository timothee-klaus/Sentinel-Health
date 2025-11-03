# Sentinel Health

**Sentinel Health** est une application mobile et web conçue pour améliorer la prévention en santé publique grâce à l’intelligence artificielle. Elle permet aux citoyens de s’auto-évaluer quotidiennement sur des indicateurs de bien-être (sommeil, activité physique, alimentation, hydratation, stress, humeur), tout en fournissant aux institutions une vision agrégée et anonyme de la situation sanitaire collective.

## Objectifs

- Offrir une auto-évaluation guidée par IA à chaque utilisateur
- Fournir des recommandations personnalisées et du contenu éducatif
- Générer des indicateurs anonymisés pour les institutions de santé publique
- Visualiser les tendances collectives via un tableau de bord web

## Technologies utilisées

- **Flutter** pour l’application mobile (Clean Architecture + MVVM)
- **React** pour l’interface web institutionnelle
- **FastAPI** ou **Spring Boot** pour le backend REST sécurisé
- **PostgreSQL** pour la base de données
- **Modèle NLP pré-entraîné** (Hugging Face) pour l’analyse textuelle
- **OpenFoodFacts API** pour l’analyse nutritionnelle

## Fonctionnalités principales

### Application mobile

- Auto-évaluation quotidienne par questions contextuelles
- Analyse intelligente par IA avec explications causales
- Recommandations personnalisées et fiches éducatives
- Historique personnel et visualisation des tendances
- Mode hors ligne avec synchronisation automatique

### Interface web

- Dashboard anonymisé par région, âge, sexe, période
- Courbes d’évolution et détection de signaux faibles
- Export des données filtrées
- Système d’alertes collectives (optionnel)

### Backend

- Authentification sécurisée (JWT)
- Analyse NLP + moteur de règles
- Agrégation et anonymisation des données
- Intégration OpenFoodFacts

## Structure du projet mobile (Flutter)

```Code
lib/
├── core/             # Constantes, thèmes, erreurs, utils
├── data/             # API, cache local, modèles, mappers
├── domain/           # Entités métier, cas d’usage, interfaces
├── presentation/     # UI, écrans, viewmodels, widgets
├── services/         # Synchronisation, IA, notifications
└── main.dart         # Point d’entrée
```


## Installation

1. Cloner le dépôt
2. Configurer les variables d’environnement (API, base de données)
3. Lancer l’application mobile (`flutter run`)

## Éthique et confidentialité

- Données anonymisées systématiquement
- Chiffrement des informations sensibles
- Retrait des données possible à tout moment
- Transparence sur les algorithmes utilisés

## Équipe

Le projet est développé par une équipe de 4 membres :
- Développement mobile Flutter
- Spring Boot + interface web
- Intégration IA (NLP + moteur de règles)
- UX/UI et contenu éducatif

## Perspectives

- Assistant vocal santé
- Apprentissage automatique sur l’historique utilisateur
- Intégration d’objets connectés
- Extension du dashboard à d’autres indicateurs
