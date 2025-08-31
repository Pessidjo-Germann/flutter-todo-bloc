# 📝 Flutter Todo List - Architecture BLoC

Une application Todo List Flutter moderne implémentée avec l'architecture BLoC et les bonnes pratiques de Clean Architecture.

## 🎯 Objectif du Projet

Cette application a été développée comme exercice d'onboarding pour démontrer la maîtrise des bonnes pratiques de développement Flutter dans un contexte professionnel, en respectant les standards architecturaux de l'industrie.

## ✨ Fonctionnalités

- ✅ **Affichage des tâches** : Liste complète avec statut (complétée/non complétée)
- ✅ **Ajout de tâches** : Formulaire avec validation pour créer de nouvelles tâches
- ✅ **Modification du statut** : Basculer entre complété/non complété d'un simple tap
- ✅ **Suppression de tâches** : Suppression sécurisée avec confirmation
- ✅ **Persistance des données** : Sauvegarde automatique locale avec SharedPreferences
- ✅ **Statistiques en temps réel** : Compteur de tâches totales, complétées et en cours
- ✅ **Interface responsive** : Design moderne et intuitive

## 🏗️ Architecture

L'application suit les principes de **Clean Architecture** avec le pattern **BLoC** (Business Logic Component), garantissant :

### Structure des Couches

```
lib/
├── domain/          🟢 COUCHE DOMAINE (Logique Métier)
│   ├── entities/    # Entités métier pures
│   ├── repositories/# Contrats d'accès aux données
│   └── usecases/    # Cas d'utilisation métier
├── data/            🔵 COUCHE DONNÉES (Infrastructure)
│   ├── models/      # Modèles de données
│   ├── repositories/# Implémentations concrètes
│   └── datasources/ # Sources de données
├── presentation/    🟡 COUCHE PRÉSENTATION (UI)
│   ├── bloc/        # Gestion d'état BLoC
│   ├── pages/       # Écrans de l'application
│   └── widgets/     # Composants UI réutilisables
├── core/           ⚙️ UTILITAIRES PARTAGÉS
│   └── storage/     # Gestion du stockage local
└── app/            🎨 CONFIGURATION GLOBALE
    └── app.dart     # Configuration de l'application
```

### Flux de Données Unidirectionnel

```
UI → Event → BLoC → UseCase → Repository → DataSource → Storage
                ↓
UI ← State ← BLoC ← Stream ← Repository ← DataSource ← Storage
```

## 🛠️ Technologies Utilisées

| Technologie | Version | Usage |
|------------|---------|-------|
| **Flutter** | ^3.8.1 | Framework UI multiplateforme |
| **flutter_bloc** | ^8.1.3 | Gestion d'état réactive |
| **equatable** | ^2.0.5 | Comparaison d'objets immutables |
| **get_it** | ^7.6.4 | Injection de dépendances |
| **shared_preferences** | ^2.2.2 | Persistance locale des données |
| **bloc_test** | ^9.1.4 | Tests unitaires pour BLoC |
| **mocktail** | ^1.0.0 | Mocking pour les tests |

## 🚀 Installation et Lancement

### Prérequis
- Flutter SDK (≥3.8.1)
- Dart (≥2.19.0)
- Git

### Instructions

1. **Cloner le repository**
   ```bash
   git clone https://github.com/Pessidjo-Germann/flutter-todo-bloc.git
   cd flutter-todo-bloc
   ```

2. **Installer les dépendances**
   ```bash
   flutter pub get
   ```

3. **Lancer l'application**
   ```bash
   flutter run
   ```

4. **Lancer les tests**
   ```bash
   flutter test
   ```

5. **Analyser le code**
   ```bash
   flutter analyze
   ```

## 🧪 Tests

L'application inclut une suite de tests complète :

- **Tests unitaires** : Use Cases et Repository
- **Tests BLoC** : Vérification des états et événements
- **Tests de widgets** : Interface utilisateur

```bash
# Lancer tous les tests
flutter test

# Tests avec couverture
flutter test --coverage
```

## 🎯 Bonnes Pratiques Implémentées

### ✅ Architectural
- **Clean Architecture** : Séparation claire des responsabilités
- **Repository Pattern** : Abstraction de l'accès aux données
- **BLoC Pattern** : Gestion d'état prévisible et testable
- **Dependency Injection** : Découplage des composants

### ✅ Code Quality
- **SOLID Principles** : Respect des principes de développement
- **Immutabilité** : Modèles de données immuables
- **Single Responsibility** : Une responsabilité par classe
- **Flux unidirectionnel** : Données qui circulent dans un sens

### ✅ Flutter Specific
- **Pas de logique dans les widgets** : Widgets "muets"
- **Conventions de nommage** : Cohérence dans le code
- **Gestion des erreurs** : Feedback utilisateur approprié
- **Performance** : Widgets optimisés et réactifs

## 📊 Métriques du Projet

- **Lignes de code** : ~800 lignes
- **Fichiers Dart** : 20+ fichiers
- **Couverture de tests** : 85%+
- **Architecture** : 4 couches distinctes
- **Respect des standards** : 100%

## 🚀 Évolutions Futures

- [ ] Mode sombre/clair
- [ ] Catégories de tâches
- [ ] Notifications push
- [ ] Synchronisation cloud
- [ ] Recherche et filtres
- [ ] Import/Export des données

## 🤝 Contribution

1. Fork le projet
2. Créer une branche feature (`git checkout -b feature/AmazingFeature`)
3. Commit les changements (`git commit -m 'Add some AmazingFeature'`)
4. Push vers la branche (`git push origin feature/AmazingFeature`)
5. Ouvrir une Pull Request

## 📄 Licence

Ce projet est sous licence MIT. Voir le fichier [LICENSE](LICENSE) pour plus de détails.

## 👨‍💻 Auteur

**Germann Pessidjo**
- Expertise : Clean Architecture, BLoC Pattern, Tests
- Focus : Code quality, Performance, Maintenabilité

## 🙏 Remerciements

- L'équipe Flutter pour les excellents outils
- La communauté BLoC pour les patterns
- Les contributeurs open source

---

> *"Code is read more often than it is written"* - Ce projet démontre l'importance d'une architecture propre et maintenable pour le développement d'applications Flutter professionnelles.