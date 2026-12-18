# TP de développement mobile

Première année du cycle ingénieur ILIA — ENSA de Fès

Chaque TP est indépendant. Les projets Java utilisent le SDK Android 37 et fonctionnent à partir d’Android 11. Pour Flutter, utiliser le SDK Flutter avec un appareil Android ou un émulateur démarré. Les tests de widgets se lancent avec `flutter test` depuis chaque projet Flutter.

## Android avec XML et Java

### [Calculatrice normale et scientifique](Android-XML-Java/Calculatrice/)

Le clavier de base permet les quatre opérations dans l’ordre de saisie. Le commutateur affiche deux lignes supplémentaires pour les calculs scientifiques en degrés.

**Technologies** — Android, XML, Java

Ouvrir le dossier `Calculatrice` dans Android Studio, attendre la synchronisation Gradle, sélectionner un appareil et cliquer sur **Run**. Essayer `30` puis `sin` ou `2`, `xʸ`, `8`, `=`.

<img src="screenshots/android-normale.png" alt="Division en mode normal" width="220"> <img src="screenshots/android-scientifique.png" alt="Puissance en mode scientifique" width="220">

### [Authentification](Android-XML-Java/Authentification/)

Deux activités permettent de créer un compte et de se connecter. Le compte de démonstration reste en mémoire tant que le processus existe. Une nouvelle inscription remplace le compte précédent.

**Technologies** — Android, XML, Java

Ouvrir `Authentification` dans Android Studio, attendre la synchronisation Gradle puis cliquer sur **Run**. Choisir **Créer un compte**, saisir un nom de deux caractères minimum, une adresse valide et un mot de passe fictif de six caractères minimum. Reprendre ces identifiants sur la page de connexion.

<img src="screenshots/android-connexion.png" alt="Page de connexion" width="220"> <img src="screenshots/android-inscription.png" alt="Formulaire d’inscription" width="220"> <img src="screenshots/android-bienvenue.png" alt="Connexion réussie" width="220">

## Flutter

### [To-do List](Flutter/TodoList/)

Une connexion simulée mène à la liste de tâches. On peut ajouter, modifier, cocher et supprimer des tâches. La déconnexion efface la liste.

**Technologies** — Flutter, Dart, Material

Dans `TodoList`, lancer `flutter pub get` puis `flutter run`. Saisir un nom et un mot de passe fictif de six caractères minimum.

<img src="screenshots/flutter-connexion.png" alt="Connexion à la liste" width="220"> <img src="screenshots/flutter-taches.png" alt="Liste après ajout et validation" width="220">

### [Movies](Flutter/Movies/)

La grille affiche la première page de films populaires de TMDB. La recherche filtre les titres déjà chargés. Toucher une affiche ouvre une fiche avec le titre, l’image et le résumé.

**Technologies** — Flutter, Dart, package http, API TMDB

Dans `Movies`, copier `.env.example` en `.env.local` et renseigner `TMDB_API_KEY` avec une clé API v3 de TMDB. Lancer `flutter pub get` puis `flutter run --dart-define-from-file=.env.local` avec une connexion Internet.

<img src="screenshots/flutter-films.png" alt="Films populaires" width="220"> <img src="screenshots/flutter-recherche.png" alt="Filtre par titre" width="220"> <img src="screenshots/flutter-details.png" alt="Détails du film" width="220">
