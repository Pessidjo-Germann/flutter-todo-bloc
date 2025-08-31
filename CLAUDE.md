# Plan d'Exercice - Application Todo List avec BLoC

## Objectif
Développer une application Flutter de gestion de tâches (Todo List) en respectant les bonnes pratiques architecturales décrites dans le tutoriel d'onboarding, en utilisant l'architecture BLoC au lieu de MVVM.

## Fonctionnalités Requises
1. **Affichage des tâches** : Liste des tâches avec statut (complétée/non complétée)
2. **Ajout de tâches** : Possibilité d'ajouter de nouvelles tâches
3. **Modification du statut** : Marquer une tâche comme complétée/non complétée
4. **Suppression de tâches** : Supprimer une tâche de la liste
5. **Persistance des données** : Sauvegarde locale avec shared_preferences ou sqflite

## Architecture Choisie : BLoC Pattern
Au lieu du pattern MVVM suggéré dans le tutoriel, nous utiliserons l'architecture BLoC (Business Logic Component) qui est une approche recommandée pour Flutter.

### Structure de l'Architecture
```
lib/
├── main.dart
├── app/
│   └── app.dart
├── core/
│   ├── database/
│   │   └── database_helper.dart
│   └── constants/
│       └── app_constants.dart
├── data/
│   ├── models/
│   │   └── task_model.dart
│   ├── repositories/
│   │   ├── task_repository.dart
│   │   └── task_repository_impl.dart
│   └── datasources/
│       ├── local_datasource.dart
│       └── local_datasource_impl.dart
├── domain/
│   ├── entities/
│   │   └── task.dart
│   ├── repositories/
│   │   └── task_repository.dart
│   └── usecases/
│       ├── add_task.dart
│       ├── delete_task.dart
│       ├── get_tasks.dart
│       └── update_task.dart
├── presentation/
│   ├── bloc/
│   │   ├── tasks_bloc.dart
│   │   ├── tasks_event.dart
│   │   └── tasks_state.dart
│   ├── pages/
│   │   └── tasks_page.dart
│   └── widgets/
│       ├── task_item.dart
│       └── add_task_dialog.dart
└── injection_container.dart
```

## Exigences Techniques Respectées

### 1. Séparation des Préoccupations
- **Couche Présentation** : Widgets et BLoC pour la logique UI
- **Couche Domaine** : Entités et cas d'utilisation (use cases)
- **Couche Données** : Repositories et sources de données

### 2. Repository Pattern
- Interface abstraite `TaskRepository` dans le domaine
- Implémentation concrète `TaskRepositoryImpl` dans les données
- Isolation de la logique d'accès aux données

### 3. BLoC Pattern (à la place de MVVM)
- **BLoC** : Gestion des états et événements
- **Events** : Actions utilisateur (ajout, suppression, modification)
- **States** : États de l'application (loading, loaded, error)

### 4. Injection de Dépendances
- Utilisation de `get_it` pour l'injection de dépendances
- Configuration centralisée dans `injection_container.dart`

### 5. Gestion des Données
- **Flux unidirectionnel** : Events → BLoC → States → UI
- **Modèles immuables** : Utilisation de `freezed` pour les modèles
- **Persistance locale** : SQLite avec `sqflite`

## Dépendances Requises

```yaml
dependencies:
  flutter:
    sdk: flutter
  flutter_bloc: ^8.1.3
  equatable: ^2.0.5
  get_it: ^7.6.4
  sqflite: ^2.3.0
  path: ^1.8.3
  freezed_annotation: ^2.4.1

dev_dependencies:
  flutter_test:
    sdk: flutter
  build_runner: ^2.4.7
  freezed: ^2.4.6
  json_serializable: ^6.7.1
  bloc_test: ^9.1.4
  mocktail: ^1.0.0
```

## Plan de Développement

### Phase 1: Configuration de Base
1. ✅ Créer la structure des dossiers
2. ✅ Configurer les dépendances
3. ✅ Mettre en place l'injection de dépendances

### Phase 2: Couche Données
1. ✅ Créer l'entité Task (domaine)
2. ✅ Créer le modèle TaskModel avec freezed
3. ✅ Implémenter la base de données locale (SQLite)
4. ✅ Créer les sources de données (Local DataSource)
5. ✅ Implémenter le Repository

### Phase 3: Couche Domaine
1. ✅ Créer les cas d'utilisation (Use Cases)
2. ✅ Définir les contrats du Repository

### Phase 4: Couche Présentation
1. ✅ Créer les événements BLoC
2. ✅ Créer les états BLoC
3. ✅ Implémenter le BLoC
4. ✅ Créer les widgets UI
5. ✅ Intégrer avec les BLoCs

### Phase 5: Tests
1. ⏳ Tests unitaires pour les Use Cases
2. ⏳ Tests pour le Repository
3. ⏳ Tests BLoC
4. ⏳ Tests de widgets

### Phase 6: Documentation
1. ⏳ Finaliser le README.md
2. ⏳ Documenter les choix architecturaux
3. ⏳ Instructions d'exécution

## Bonnes Pratiques Appliquées

1. **Clean Architecture** : Séparation claire des couches
2. **SOLID Principles** : Respect des principes de développement
3. **Immutabilité** : Modèles de données immuables avec freezed
4. **Testabilité** : Architecture permettant des tests unitaires
5. **Injection de Dépendances** : Découplage des composants
6. **Single Responsibility** : Chaque classe a une responsabilité unique

## Critères d'Évaluation Visés

- **Qualité du Code (30%)** : Code propre, conventions respectées
- **Bonnes Pratiques Architecturales (30%)** : Architecture BLoC respectée
- **Fonctionnalité (20%)** : Toutes les fonctionnalités implémentées
- **Tests (10%)** : Tests unitaires pour la logique métier
- **Documentation (10%)** : README complet et explicatif

## Notes Spécifiques sur l'Utilisation de BLoC

Le tutoriel recommande MVVM, mais nous utilisons BLoC car :
1. **Pattern officiel Flutter** : Recommandé par l'équipe Flutter
2. **Gestion d'état robuste** : Meilleure séparation état/logique
3. **Testabilité supérieure** : BLoC facilite les tests unitaires
4. **Flux réactif** : Stream-based, idéal pour Flutter
5. **Respect des bonnes pratiques** : Séparation des préoccupations maintenue

Cette approche respecte tous les principes du tutoriel tout en utilisant une architecture plus moderne et adaptée à l'écosystème Flutter actuel.