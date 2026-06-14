# Rapport - Activité Firebase

## 1. Objectif de l'application

L'application *Magazine Infos* a pour objectif de gérer les rédacteurs d’un magazine numérique. Elle permet d’effectuer les opérations principales de gestion de données, à savoir : ajouter, consulter, modifier et supprimer un rédacteur.

---

## 2. Configuration Firebase

Le projet utilise Firebase Firestore comme base de données afin de stocker les informations des rédacteurs.

La structure mise en place est la suivante :

* Collection : `redacteurs`
* Champs :

    * `nom` (String)
    * `specialite` (String)
* Identifiant : généré automatiquement par Firestore

Le fichier de configuration `google-services.json` est correctement placé dans le dossier `android/app/` afin d'assurer la connexion entre l'application Flutter et Firebase.

---

## 3. Architecture MVC

L'application respecte une architecture de type MVC (Model - View - Controller), permettant une bonne organisation du code et une séparation claire des responsabilités :

* **Model** : `lib/models/redacteur.dart`
  → Définit la structure des données d’un rédacteur

* **Controller** : `lib/controllers/redacteur_controller.dart`
  → Gère toutes les interactions avec Firebase (CRUD)

* **Views** : `lib/views/`
  → Contient les interfaces utilisateur

* **Widgets réutilisables** : `lib/widgets/`
  → Permet de factoriser certains éléments d’interface

Les vues n'accèdent jamais directement à la base de données. Toutes les opérations passent par le contrôleur, ce qui garantit une meilleure maintenabilité du projet.

---

## 4. Opérations CRUD

L'application implémente l’ensemble des opérations CRUD :

* **Create** :
  La méthode `ajouterRedacteur()` permet d’ajouter un nouveau rédacteur dans Firestore.

* **Read** :
  Les données sont récupérées en temps réel grâce à un `StreamBuilder` connecté à `redacteursStream`.

* **Update** :
  La méthode `modifierRedacteur()` met à jour les informations d’un rédacteur existant.

* **Delete** :
  La méthode `supprimerRedacteur()` permet de supprimer un rédacteur de la base de données.

---

## 5. Interfaces

L’application propose plusieurs interfaces utilisateur :

* Une page d’accueil avec présentation du magazine et navigation via un Drawer
* Une page d’ajout avec formulaire de saisie
* Une page de liste affichant les rédacteurs sous forme de cartes
* Une page de modification avec champs pré-remplis
* Une page de suppression avec confirmation utilisateur

Ces interfaces permettent une navigation simple et une utilisation intuitive de l’application.

---

## 6. Difficultés rencontrées et solutions

La principale difficulté rencontrée a été la mise en place d’une bonne séparation entre l’interface utilisateur et la gestion des données.

Pour résoudre cela, toutes les opérations liées à Firebase ont été centralisées dans le contrôleur `RedacteurController`. Cette approche a permis de respecter l’architecture MVC et de rendre le code plus lisible et maintenable.

Une autre difficulté concernait la gestion des flux de données en temps réel avec `StreamBuilder`, qui a nécessité une bonne compréhension du fonctionnement des streams en Flutter.

---

## 7. Conclusion

Cette activité a permis de mettre en pratique plusieurs concepts importants du développement mobile avec Flutter, notamment l’utilisation de Firebase Firestore, la gestion des formulaires, la navigation entre pages et l’architecture MVC.

Elle constitue une base solide pour le développement d’applications mobiles structurées et connectées à une base de données distante.
