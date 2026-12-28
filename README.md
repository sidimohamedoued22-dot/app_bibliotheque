RELAIS : Bibliothèque numérique collaborative pour étudiants
📖 Présentation du projet

Relais est une application multiplateforme développée avec Flutter et Dart, conçue pour faciliter l'accès, l'organisation et le partage des ressources pédagogiques entre étudiants.

Elle permet aux étudiants de retrouver leurs supports de cours, travaux dirigés (TD), travaux pratiques (TP) et anciennes épreuves dans un espace numérique organisé selon leur filière, leur niveau d'études et leurs matières.

L'objectif principal est de centraliser les documents académiques afin de simplifier leur consultation et de favoriser l'entraide entre étudiants.

🎯 Objectifs du projet

Le projet Relais poursuit plusieurs objectifs :

Centraliser les ressources pédagogiques dans une bibliothèque numérique.
Faciliter l'accès aux documents selon la filière et le niveau d'études.
Encourager le partage de connaissances entre étudiants.
Simplifier la recherche de cours, TD, TP et épreuves.
Offrir une interface intuitive et adaptée aux besoins des étudiants.
⚙️ Fonctionnalités principales
1. 👤 Inscription des étudiants

L'application permet de créer un profil étudiant en renseignant :

Prénom et nom
Adresse e-mail
Filière
Niveau d'études
2. 🏠 Page d'accueil

L'accueil présente les différentes matières correspondant à la filière et au niveau sélectionnés.

Chaque matière affiche le nombre de documents disponibles.

L'étudiant peut également consulter les matières d'une autre classe.

3. 📚 Consultation des documents

Les ressources sont classées en quatre catégories :

Cours
Travaux dirigés (TD)
Travaux pratiques (TP)
Épreuves d'examens
4. ➕ Ajout de documents

Les étudiants peuvent contribuer à la bibliothèque en ajoutant des documents.

Chaque document possède :

Un titre
Un lien vers la ressource
Une filière
Un niveau
Une matière
Un type de document
5. 🔎 Recherche de documents

Un moteur de recherche permet de retrouver des ressources à partir de leur titre, indépendamment de la filière ou du niveau.

6. 👤 Gestion du profil

Chaque étudiant peut :

Consulter ses informations personnelles.
Modifier sa filière et son niveau.
Retrouver les documents qu'il a ajoutés.
Se déconnecter.
7. 🎨 Personnalisation

L'application propose :

Un mode clair.
Un mode sombre.
Une navigation par menu latéral.
Une interface organisée autour de cartes et de catégories.
🛠️ Technologies utilisées
Technologie	Utilisation
Flutter	Développement de l'interface multiplateforme
Dart	Programmation de l'application
Material Design	Composants graphiques
SharedPreferences	Stockage local des informations
Git	Gestion des versions
GitHub	Hébergement et collaboration
💾 Gestion des données

Dans sa version actuelle, Relais utilise des données d'exemple pour présenter les matières et les documents.

Les informations du profil étudiant et les documents ajoutés sont enregistrés localement grâce à SharedPreferences.

Cela permet de retrouver ces informations après la fermeture de l'application.

Limite actuelle : les documents ajoutés ne sont pas automatiquement partagés entre différents utilisateurs ou appareils. Une base de données distante et un service de synchronisation pourront être intégrés ultérieurement.

🚀 Installation et exécution

Prérequis :

Flutter SDK
Dart SDK
Visual Studio Code ou Android Studio
Git

1. Cloner le dépôt :

git clone https://github.com/sidimohamedoued22-dot/app_bibliotheque.git

2. Accéder au projet :

cd app_bibliotheque

3. Installer les dépendances :

flutter pub get

4. Lancer l'application :

flutter run

Pour lancer l'application dans Chrome :

flutter run -d chrome
🔮 Perspectives d'amélioration

Les évolutions envisagées comprennent :

L'intégration d'une base de données centralisée.
L'authentification sécurisée des étudiants.
Le partage des documents en temps réel.
Le téléchargement et la consultation hors ligne des ressources.
L'ajout de nouvelles filières et de nouveaux niveaux.
La gestion des documents par des administrateurs.
👥 Collaboration

Ce projet est développé de manière collaborative à l'aide de Git et GitHub.

Chaque membre peut participer à l'amélioration des fonctionnalités, à la correction des erreurs et à l'évolution de l'application.