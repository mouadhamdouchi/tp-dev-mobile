# Movies

La grille affiche la première page de films populaires de TMDB. La recherche filtre les titres déjà chargés. Toucher une affiche ouvre une fiche avec le titre, l’image et le résumé.

**Technologies** — Flutter, Dart, package http, API TMDB

Dans `Movies`, copier `.env.example` en `.env.local` et renseigner `TMDB_API_KEY` avec une clé API v3 de TMDB. Lancer `flutter pub get` puis `flutter run --dart-define-from-file=.env.local` avec une connexion Internet.

<img src="../../screenshots/flutter-films.png" alt="Films populaires" width="220"> <img src="../../screenshots/flutter-recherche.png" alt="Filtre par titre" width="220"> <img src="../../screenshots/flutter-details.png" alt="Détails du film" width="220">
