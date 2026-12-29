# Relais

Application mobile Flutter qui permet aux étudiants ingénieurs de l'ESMT de partager et de retrouver leurs cours, TD, TP et épreuves au même endroit.

## Pourquoi Relais ?

Les supports de cours circulent souvent entre messageries, clés USB et dossiers Drive séparés : on les perd, et les nouveaux étudiants ne savent pas où chercher. Relais les classe par **filière, niveau, matière et type**, pour que chaque promotion profite de ce que les autres ont partagé.

L'application n'héberge pas les fichiers. Chaque document est un **lien** (Google Drive, par exemple) accompagné de ses informations.

## Classement des documents

- **Filières** : Télécoms et Services, Intelligence Artificielle, Ingénieur d'Affaires
- **Niveaux** : INGC 1, INGC 2, INGC 3
- **Matières** : liste propre à chaque filière et niveau
- **Types** : Cours, TD, TP, Épreuves

## Fonctionnalités et écrans

### Inscription
L'étudiant saisit son prénom, son nom, son e-mail, sa filière, son niveau et un mot de passe d'au moins 6 caractères, à confirmer.

### Connexion
Avec l'e-mail et le mot de passe. La session est conservée : au démarrage, un étudiant déjà connecté arrive sur l'accueil (une connexion au réseau ou des données en cache sont nécessaires pour relire son profil).

### Accueil
Affiche les matières de la classe de l'étudiant sous forme de cartes, avec le nombre de documents et un petit graphique par type (Cours, TD, TP, Épreuves). Il est possible de consulter une autre classe.

### Documents d'une matière
Quatre onglets, un par type. Toucher un document ouvre son lien. Le bouton d'ajout préremplit la filière, le niveau et la matière.

### Recherche
Cherche dans le titre, la matière, la filière, le niveau et le type.

### Ajout d'un document
Titre, lien commençant par `http://` ou `https://`, filière, niveau, matière et type. Le document devient visible par tous les étudiants connectés.

### Profil
Affiche les informations de l'étudiant et la liste de ses documents, qu'il peut supprimer. Il peut modifier son prénom, son nom, sa filière et son niveau (pas son e-mail), et se déconnecter.

### Navigation et affichage
Un menu latéral donne accès aux pages principales et à la déconnexion. Un bouton permet de passer du mode clair au mode sombre. Une page 404 gère les adresses inconnues.

## Technologies

| Élément | Rôle |
|---|---|
| Flutter / Dart | Interface de l'application |
| Firebase Authentication | Comptes et connexion |
| Cloud Firestore | Base de données partagée, mise à jour en temps réel |
| `shared_preferences` | Copie locale du profil |
| `url_launcher` | Ouverture des liens |
| `google_fonts` | Polices |

## Organisation du code

```
lib/
├── main.dart              démarrage et initialisation de Firebase
├── firebase_options.dart  configuration générée par FlutterFire
├── pages/                 les écrans
├── components/            éléments réutilisables (champs, boutons, cartes, menu)
├── services/              accès à Firebase et au stockage local
├── models/                classes Etudiant et Document
├── data/                  filières, niveaux, matières, types
└── utils/                 routes, thème, styles, session
```

Les pages appellent les **services**, qui communiquent avec Firebase. Les **modèles** définissent la forme des données.

## Installation

Prérequis : Flutter, Android Studio (avec un émulateur ou un téléphone) et un JDK 21.

```bash
git clone <adresse-du-dépôt>
cd app_bibliotheque
flutter pub get
flutter run
```

Pour utiliser un autre projet Firebase : créer le projet, activer la connexion par e-mail et mot de passe, créer la base Firestore, publier les règles ci-dessous, puis lancer `flutterfire configure`.

## Modifications : passage du stockage local à Firebase

### Configuration
- Projet Firebase `relais-esmt`, application Android `sn.esmt.relais` (`applicationId` changé, `namespace` inchangé)
- Authentication par e-mail et mot de passe
- Cloud Firestore (édition Standard, base `(default)`)
- Paquets ajoutés : `firebase_core`, `firebase_auth`, `cloud_firestore`
- Fichiers générés par `flutterfire configure` : `lib/firebase_options.dart`, `android/app/google-services.json`, `firebase.json`, plugin Google Services dans Gradle

### Code
| Fichier | Modification |
|---|---|
| `lib/main.dart` | Initialise Firebase et recharge le profil si une session existe |
| `lib/services/auth_service.dart` | Inscription, connexion, chargement et mise à jour du profil, déconnexion ; annule le compte si le profil ne s'enregistre pas |
| `lib/services/document_service.dart` | Lecture en temps réel, ajout et suppression des documents |
| `lib/services/stockage_service.dart` | Ne garde plus que la copie locale du profil |
| `lib/models/document.dart` | Identifiant Firestore, auteur (UID) et date d'ajout |
| `lib/pages/page_connexion.dart` | Connexion Firebase avec messages d'erreur |
| `lib/pages/page_inscription.dart` | Mot de passe et confirmation |
| `lib/pages/page_accueil.dart`, `page_documents.dart`, `page_recherche.dart` | Documents lus depuis Firestore |
| `lib/pages/page_ajout.dart` | Enregistrement dans Firestore, vérification du lien |
| `lib/pages/page_profil.dart` | Mes documents, suppression, déconnexion |
| `lib/pages/page_modifier_profil.dart` | Profil enregistré dans Firestore, e-mail non modifiable |
| `lib/components/drawer_perso.dart` | La déconnexion du menu déconnecte de Firebase |
| `lib/components/champ_texte.dart` | Options mot de passe masqué et lecture seule |
| `test/widget_test.dart` | Test du modèle `Etudiant` |

## Structure de la base

```
etudiants/{uid}
  prenom, nom, email, filiere, niveau          (string)

documents/{id automatique}
  titre, lien, filiere, niveau, matiere, type  (string)
  auteur      (string : UID)
  dateAjout   (timestamp)
```

## Règles de sécurité Firestore

À publier dans la console (Firestore > Règles) :

```
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {

    match /etudiants/{uid} {
      allow read, write: if request.auth != null && request.auth.uid == uid;
    }

    match /documents/{docId} {
      allow read: if request.auth != null;
      allow create: if request.auth != null
        && request.resource.data.auteur == request.auth.uid;
      allow update: if request.auth != null
        && resource.data.auteur == request.auth.uid
        && request.resource.data.auteur == request.auth.uid;
      allow delete: if request.auth != null
        && resource.data.auteur == request.auth.uid;
    }
  }
}
```

## Lancer le projet

```bash
flutter pub get
flutter analyze
flutter test
flutter run
```

Le build Android avec Gradle 8.12 ne fonctionne pas avec Java 25. Utiliser Java 21 :

```bash
flutter config --jdk-dir="<chemin du JDK 21>"
```

## État actuel
- `flutter analyze` : aucune erreur ni avertissement, seulement des avis de dépréciation de `material.dart`
- `flutter test` : réussi
- Build Android : à relancer avec Java 21

## Limites connues
- Un document créé à la main sans champ `auteur` ne peut pas être supprimé depuis l'application.
- Sur l'accueil, le nombre affiché additionne Cours, TD, TP et Épreuves.