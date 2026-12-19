# Authentication App : connexion, inscription et tableau de bord (Flutter)

Application Flutter d'apprentissage autour des **parcours d'authentification** et de la **saisie de données** : formulaires, navigation par onglets et graphique de synthèse.

## Fonctionnalités

- **Connexion** et **inscription** avec formulaires (`TextFormField`).
- **Navigation par onglets** (`BottomNavigationBar`) : accueil, statistiques, liste.
- **Formulaire de données** pour saisir des informations utilisateur.
- **Graphique** circulaire de synthèse avec `fl_chart`.
- **Thème** centralisé (palette de couleurs dans `lib/Theme/app_colors.dart`).

## Structure

```
lib/
├── main.dart
├── Theme/app_colors.dart
└── screens/   login, inscription, navigation, formulaire, graphique
```

## Lancer le projet

```bash
flutter pub get
flutter run
```

## Stack

Flutter · Dart · fl_chart

## Auteur

**Oumar Bah Touré**, Software & AI Engineer : [Portfolio](https://bahoumartoure.vercel.app) · [LinkedIn](https://www.linkedin.com/in/bahoumartoure)
