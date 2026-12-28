# SkillNest V2 — Plateforme de formation en ligne

## 1. Présentation du projet

**SkillNest** est une plateforme de formation en ligne qui permet aux utilisateurs de consulter un catalogue de cours, de découvrir leur programme et de s'inscrire aux formations.

La version V2 étend la version V1 en ajoutant la gestion des utilisateurs, des leçons et des inscriptions.

### Objectifs

- Consulter les cours publiés.
- Filtrer les cours par catégorie.
- Consulter les détails et le programme d'un cours.
- Créer un compte apprenant.
- Gérer les inscriptions aux formations.
- Permettre à l'administrateur de gérer les cours.

## 2. Technologies utilisées

| Technologie | Utilisation |
|---|---|
| HTML5 | Structure des pages |
| CSS3 | Mise en forme |
| PHP 8.3 | Logique côté serveur |
| MySQL 8.4 | Gestion de la base de données |
| PDO | Connexion PHP à MySQL |
| Docker | Conteneurisation |
| Docker Compose | Lancement des services |
| Git / GitHub | Gestion de versions |

## 3. Architecture du projet

```text
SkillNest/
├── Dockerfile
├── docker-compose.yml
├── README.md
├── sql/
│   ├── schema.sql
│   ├── seed.sql
│   ├── queries.sql
│   └── errors.sql
├── docs/
│   ├── erd.png
│   └── use-case.png
└── src/
    ├── config/
    │   └── database.php
    ├── includes/
    ├── index.php
    ├── course.php
    ├── register.php
    └── style.css
```

## 4. Modélisation de la base de données

La base de données `skillnest` contient cinq tables principales :

- **categories** : stocke les catégories des formations.
- **courses** : stocke les informations des cours.
- **users** : stocke les comptes des utilisateurs et leurs rôles.
- **lessons** : stocke les leçons de chaque cours.
- **enrollments** : stocke les inscriptions des apprenants aux cours.

### Relations principales

- Une catégorie peut contenir plusieurs cours.
- Un cours appartient à une seule catégorie.
- Un cours peut contenir plusieurs leçons.
- Un utilisateur peut effectuer plusieurs inscriptions.
- Un cours peut recevoir plusieurs inscriptions.
- La relation entre `users` et `courses` est de type N:N, réalisée à travers la table `enrollments`.

### Diagrammes

**Diagramme ERD :**

![ERD](docs/erd.png)

**Diagramme de cas d'utilisation :**

![Use Case Diagram](docs/use-case.png)

## 5. Installation et lancement avec Docker Compose

### Prérequis

- Docker
- Docker Compose
- Git

### Cloner le projet

```bash
git clone https://github.com/eddif-bouchra/SkillNest_V2.git
cd SkillNest
```

### Démarrer les services

```bash
docker compose up -d --build
```

Cette commande démarre deux services :

- `web` : Apache avec PHP 8.3.
- `db` : MySQL 8.4.

### Vérifier les conteneurs

```bash
docker compose ps
```

### Vérifier les logs de MySQL

```bash
docker compose logs db
```

Attendre que MySQL soit prêt avant d'utiliser l'application.

### Accéder à l'application

Ouvrir dans le navigateur :

http://localhost:8080

### Arrêter les services

```bash
docker compose stop
```

Pour les redémarrer :

```bash
docker compose start
```

**Attention :** `docker compose down -v` supprime également le volume de la base de données et donc les données enregistrées.

## 6. Configuration de la connexion PDO

La connexion à MySQL est centralisée dans :

`src/config/database.php`

Elle utilise PDO avec :

- `PDO::ERRMODE_EXCEPTION` pour gérer les erreurs.
- `PDO::FETCH_ASSOC` pour récupérer les résultats sous forme de tableaux associatifs.
- Le pilote `pdo_mysql` pour communiquer avec MySQL.

Les autres pages utilisent `require_once` pour charger cette connexion sans la recréer.

## 7. Comptes de test

Les comptes de test sont initialisés dans `sql/seed.sql`.

| Rôle | Email |
|---|---|
| Administrateur | admin@skillnest.com |
| Apprenant | À vérifier dans seed.sql |

Les mots de passe doivent être vérifiés avec les comptes réellement initialisés dans la base de données.

Les mots de passe stockés dans MySQL sont des hash, et non des mots de passe en clair.

## 8. Gestion de students_count

Dans la V1, le nombre d'inscrits était enregistré manuellement dans la table `courses`, dans la colonne `enrolled`.

Cette méthode peut provoquer des incohérences, car la valeur enregistrée ne correspond pas nécessairement au nombre réel d'inscriptions.

Dans la V2, les inscriptions sont enregistrées dans la table `enrollments`.

Le nombre réel d'inscrits doit donc être calculé à partir de cette table, par exemple avec `COUNT()` et `LEFT JOIN`.

**Conclusion :** la table `enrollments` devient la source réelle des inscriptions. Le compteur historique de la V1 ne doit pas être considéré comme une donnée fiable.

## 9. Sécurité

Plusieurs mécanismes de sécurité sont utilisés ou prévus dans le projet :

### Validation des formulaires

- Vérification des champs obligatoires.
- Vérification du format de l'adresse email avec `filter_var()`.
- Vérification de la longueur minimale du mot de passe.

### Protection des mots de passe

Utilisation de `password_hash()` pour stocker les mots de passe sous forme de hash.

La vérification d'un mot de passe lors de la connexion doit utiliser `password_verify()`.

### Protection contre les injections SQL

Utilisation des requêtes préparées PDO avec `prepare()` et `execute()` afin de séparer les données utilisateur de la requête SQL.

### Protection contre les attaques XSS

Utilisation de `htmlspecialchars()` avant d'afficher les données utilisateur dans le HTML.

### Gestion des erreurs

Les erreurs techniques de connexion à la base de données ne doivent pas être affichées directement à l'utilisateur.

### Tests de sécurité à documenter

- Soumettre le formulaire d'inscription vide.
- Tester une adresse email invalide.
- Tester une adresse email déjà utilisée.
- Vérifier que le mot de passe enregistré est hashé.
- Tester une saisie contenant des caractères HTML.
- Tester une valeur SQL malveillante dans un champ.
- Vérifier qu'un cours non publié n'est pas accessible.

## 10. Fonctionnalités réalisées

- Connexion PHP à MySQL avec PDO.
- Affichage des cours publiés.
- Filtrage des cours par catégorie.
- Consultation des détails d'un cours.
- Affichage des leçons dans l'ordre.
- Création du formulaire d'inscription.
- Validation des données du formulaire.

Les fonctionnalités de connexion, de gestion des sessions, d'inscription aux cours et d'administration sont à compléter ou à valider selon l'état final du projet.

## 11. Auteure

**Bouchra Eddif**

Étudiante à YouCode — Développement Web.

Projet réalisé dans le cadre du Sprint IV.