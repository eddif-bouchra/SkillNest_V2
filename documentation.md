# Documentation technique — SkillNest V2
## Sprint IV — Concepts et notions étudiés

**Projet :** SkillNest V2  
**Étudiante :** Bouchra Eddif  
**Formation :** YouCode  
**Technologies :** PHP, MySQL, PDO, HTML, CSS et Docker Compose

---

# 1. Introduction

SkillNest V2 est une plateforme de formation en ligne développée avec PHP et MySQL.

La V2 enrichit la première version du projet en introduisant la gestion des utilisateurs, des leçons et des inscriptions.

L'objectif technique est de comprendre comment concevoir une base de données relationnelle, récupérer des informations provenant de plusieurs tables, traiter les formulaires en PHP et protéger les données des utilisateurs.

# 2. Diagramme de cas d'utilisation (Use Case Diagram)

## 2.1 Définition

Un diagramme de cas d'utilisation représente les fonctionnalités d'un système et les interactions entre le système et ses acteurs.

Il permet de répondre à deux questions :

- Qui utilise l'application ?
- Quelles actions chaque utilisateur peut-il effectuer ?

## 2.2 Les acteurs de SkillNest

**Administrateur (Admin)**

L'administrateur est responsable de la gestion du catalogue.

Ses fonctionnalités :
- Ajouter un cours.
- Modifier un cours.
- Supprimer un cours.
- Gérer les informations des formations.

**Apprenant**

L'apprenant utilise la plateforme pour suivre des formations.

Ses fonctionnalités :
- Créer un compte.
- Consulter le catalogue.
- Filtrer les cours par catégorie.
- Consulter les détails d'un cours.
- Consulter les leçons.
- S'inscrire à un cours.
- Suivre sa progression.

## 2.3 Pourquoi utiliser ce diagramme ?

Le diagramme permet de définir clairement les responsabilités de chaque acteur et d'éviter de mélanger les fonctionnalités de l'administrateur avec celles de l'apprenant.

# 3. Modèle relationnel et ERD

## 3.1 Définition

Un ERD (Entity Relationship Diagram) est un diagramme qui représente les entités d'une base de données, leurs attributs et les relations entre elles.

Une entité correspond généralement à une table dans une base de données relationnelle.

## 3.2 Les cinq tables principales

Dans SkillNest V2, la base de données `skillnest` contient cinq tables principales.

| Table | Rôle |
|---|---|
| categories | Stocker les catégories |
| courses | Stocker les cours |
| users | Stocker les utilisateurs |
| lessons | Stocker les leçons |
| enrollments | Stocker les inscriptions |

## 3.3 Les clés primaires et étrangères

**Primary Key (PK)**

Une clé primaire identifie chaque ligne de manière unique dans une table.

Exemple : `courses.id`.

**Foreign Key (FK)**

Une clé étrangère établit une relation entre deux tables et permet de maintenir l'intégrité référentielle.

Exemple : `courses.category_id` référence `categories.id`.

## 3.4 Les types de relations

**Relation 1:N — One to Many**

Une catégorie peut contenir plusieurs cours, mais un cours appartient à une seule catégorie.

```text
categories (1) -------- (N) courses
```

Un cours peut également contenir plusieurs leçons :

```text
courses (1) -------- (N) lessons
```

**Relation N:N — Many to Many**

Un apprenant peut s'inscrire à plusieurs cours et un cours peut recevoir plusieurs apprenants.

Cette relation est réalisée grâce à la table intermédiaire `enrollments`.

```text
users (1) -------- (N) enrollments
                         |
                         |
courses (1) ------ (N) enrollments
```

La table `enrollments` permet d'enregistrer les informations propres à chaque inscription, comme la date d'inscription et la progression.

# 4. Les jointures SQL (JOIN)

## 4.1 Définition

Une jointure permet de récupérer des informations provenant de plusieurs tables en utilisant une relation entre leurs colonnes.

Dans SkillNest, les informations sont séparées dans plusieurs tables. Les jointures permettent de les réunir pour afficher des résultats complets.

## 4.2 INNER JOIN

`INNER JOIN` retourne uniquement les lignes qui possèdent une correspondance dans les deux tables.

Exemple : afficher les cours avec leur catégorie.

```sql
SELECT
    c.titre,
    c.formateur,
    cat.nom AS categorie
FROM courses c
INNER JOIN categories cat
    ON c.category_id = cat.id;
```

**Explication :**

- `courses c` : table principale.
- `categories cat` : table liée.
- `ON` : condition qui relie les deux tables.
- `c.category_id = cat.id` : correspondance entre la clé étrangère et la clé primaire.

## 4.3 LEFT JOIN

`LEFT JOIN` retourne toutes les lignes de la table de gauche, même lorsqu'aucune correspondance n'existe dans la table de droite.

Exemple : afficher tous les cours et leur nombre réel d'inscriptions.

```sql
SELECT
    c.id,
    c.titre,
    COUNT(e.id) AS nombre_inscriptions
FROM courses c
LEFT JOIN enrollments e
    ON c.id = e.course_id
GROUP BY c.id, c.titre;
```

**Pourquoi utiliser LEFT JOIN ?**

Un cours qui ne possède aucune inscription doit quand même apparaître dans le résultat avec un nombre égal à zéro.

Avec `INNER JOIN`, les cours sans inscription seraient exclus.

## 4.4 Différence entre INNER JOIN et LEFT JOIN

| INNER JOIN | LEFT JOIN |
|---|---|
| Retourne les correspondances | Conserve toutes les lignes de gauche |
| Exclut les éléments sans correspondance | Affiche aussi les éléments sans correspondance |
| Utile pour afficher les cours avec leur catégorie | Utile pour afficher tous les cours et leurs inscriptions |

# 5. Normalisation des bases de données

## 5.1 Définition

La normalisation est une méthode de conception qui consiste à organiser les données dans plusieurs tables afin de réduire les répétitions et d'éviter les incohérences.

## 5.2 Pourquoi normaliser ?

Imaginons une table contenant :

| Cours | Catégorie | Apprenant | Email |
|---|---|---|---|
| HTML | Développement Web | Youssef | youssef@example.com |
| CSS | Développement Web | Youssef | youssef@example.com |
| JavaScript | Développement Web | Salma | salma@example.com |

Le nom de la catégorie et certaines informations des apprenants sont répétées.

Cette organisation peut provoquer :
- Des répétitions inutiles.
- Des erreurs lors des modifications.
- Des difficultés lors de la suppression de données.
- Des incohérences entre plusieurs lignes.

## 5.3 Organisation dans SkillNest V2

Pour éviter ces problèmes, les données sont séparées :

- `categories` contient les catégories.
- `courses` contient les cours et référence leur catégorie.
- `users` contient les utilisateurs.
- `lessons` contient les leçons liées aux cours.
- `enrollments` contient les inscriptions.

Cette organisation facilite la maintenance et garantit une meilleure cohérence des données.

## 5.4 Les trois premières formes normales

**Première forme normale (1NF)**

Chaque colonne contient une valeur atomique, c'est-à-dire une seule valeur par cellule.

**Deuxième forme normale (2NF)**

La table respecte la 1NF et chaque attribut non-clé dépend de toute la clé primaire, et non d'une partie seulement.

**Troisième forme normale (3NF)**

La table respecte la 2NF et les attributs non-clés ne dépendent pas d'autres attributs non-clés.

L'objectif est d'éviter les dépendances transitives et les répétitions inutiles.

# 6. PDO — PHP Data Objects

## 6.1 Définition

PDO est une extension PHP qui permet de communiquer avec une base de données à travers une interface commune.

Dans SkillNest V2, PDO est utilisé pour connecter PHP à MySQL et exécuter les requêtes SQL.

## 6.2 Connexion à la base de données

La connexion est centralisée dans :

`src/config/database.php`

Exemple :

```php
$host = 'db';
$dbname = 'skillnest';
$username = 'root';
$password = 'root';
$charset = 'utf8mb4';

$dsn = "mysql:host=$host;dbname=$dbname;charset=$charset";

$pdo = new PDO($dsn, $username, $password, [
    PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
    PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
]);
```

**Explication :**

- `host` : nom du service MySQL dans Docker Compose.
- `dbname` : nom de la base de données.
- `charset` : encodage des caractères.
- `ERRMODE_EXCEPTION` : permet de déclencher des exceptions en cas d'erreur.
- `FETCH_ASSOC` : récupère les résultats sous forme de tableaux associatifs.

## 6.3 require_once

Pour utiliser la connexion dans une autre page PHP :

```php
require_once __DIR__ . '/config/database.php';
```

`require_once` inclut le fichier une seule fois, ce qui évite de recréer plusieurs connexions dans une même exécution.

## 6.4 Exécuter une requête

PDO propose plusieurs méthodes :

| Méthode | Rôle |
|---|---|
| query() | Exécuter une requête SQL sans paramètres utilisateur |
| prepare() | Préparer une requête paramétrée |
| execute() | Exécuter une requête préparée |
| fetch() | Récupérer une seule ligne |
| fetchAll() | Récupérer toutes les lignes |
| fetchColumn() | Récupérer une seule colonne |

Exemple :

```php
$stmt = $pdo->query("SELECT * FROM categories");

$categories = $stmt->fetchAll();
```

# 7. Les formulaires PHP

## 7.1 Définition

Un formulaire HTML permet à un utilisateur de saisir des informations et de les envoyer au serveur.

PHP récupère les données envoyées et peut les valider avant de les enregistrer dans MySQL.

## 7.2 GET et POST

**GET**

Les données sont transmises dans l'URL.

Exemple :

```text
index.php?category_id=2
```

Récupération en PHP :

```php
$categoryId = filter_input(
    INPUT_GET,
    'category_id',
    FILTER_VALIDATE_INT
);
```

GET est adapté aux recherches et aux filtres.

**POST**

Les données sont envoyées dans le corps de la requête HTTP et ne sont pas affichées directement dans l'URL.

Exemple :

```html
<form method="POST" action="register.php">
    <input type="text" name="nom">
    <input type="email" name="email">
    <input type="password" name="mdp">
    <button type="submit">S'inscrire</button>
</form>
```

Récupération en PHP :

```php
$nom = trim($_POST['nom'] ?? '');
$email = trim($_POST['email'] ?? '');
$mdp = $_POST['mdp'] ?? '';
```

POST est adapté à l'envoi de données, par exemple lors d'une inscription.

Attention : POST ne chiffre pas les données à lui seul. HTTPS reste nécessaire pour protéger leur transmission.

## 7.3 Validation des données

La validation permet de vérifier que les données reçues sont correctes avant leur traitement.

Exemples :

```php
if ($nom === '') {
    $erreurs[] = 'Le nom est obligatoire.';
}

if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
    $erreurs[] = "L'email n'est pas valide.";
}

if (strlen($mdp) < 8) {
    $erreurs[] = '8 caractères minimum.';
}
```

La validation doit être effectuée côté serveur, même si des contrôles existent déjà dans HTML.

# 8. Hashage des mots de passe

Un mot de passe ne doit jamais être enregistré directement en clair dans la base de données.

PHP propose deux fonctions importantes :

**password_hash()**

Cette fonction transforme le mot de passe en hash.

```php
$hash = password_hash($mdp, PASSWORD_DEFAULT);
```

Le hash obtenu est enregistré dans la colonne `mot_de_passe`.

**password_verify()**

Cette fonction vérifie si le mot de passe saisi correspond au hash enregistré.

```php
if (password_verify($mdp, $user['mot_de_passe'])) {
    // Mot de passe correct
}
```

Le hashage est différent du chiffrement : on ne cherche pas à retrouver le mot de passe original à partir du hash.

# 9. Les sessions PHP

## 9.1 Définition

Une session permet de conserver des informations concernant un utilisateur entre plusieurs requêtes HTTP.

HTTP étant un protocole sans état, le serveur ne conserve pas automatiquement le contexte d'un utilisateur d'une page à l'autre.

Les sessions permettent notamment de maintenir une connexion utilisateur.

## 9.2 Démarrer une session

```php
session_start();
```

Cette instruction doit être exécutée avant tout affichage HTML.

## 9.3 Enregistrer des informations

Après une authentification réussie :

```php
$_SESSION['user_id'] = $user['id'];
$_SESSION['role'] = $user['role'];
```

Ces informations permettent de reconnaître l'utilisateur connecté.

## 9.4 Vérifier une session

```php
if (!isset($_SESSION['user_id'])) {
    header('Location: login.php');
    exit;
}
```

Cette vérification permet de réserver certaines pages aux utilisateurs connectés.

## 9.5 Déconnexion

```php
session_start();
session_unset();
session_destroy();
```

La session est supprimée lors de la déconnexion.

**Remarque :** ces exemples présentent le mécanisme des sessions. Ils ne signifient pas que toutes ces fonctionnalités sont déjà implémentées dans SkillNest V2.

# 10. Injection SQL et protection

## 10.1 Définition

Une injection SQL est une attaque qui consiste à introduire du code SQL malveillant dans une donnée saisie par un utilisateur afin de modifier le comportement d'une requête.

## 10.2 Exemple de requête vulnérable

```php
$email = $_POST['email'];

$sql = "SELECT * FROM users WHERE email = '$email'";

$result = $pdo->query($sql);
```

Le problème est que la donnée utilisateur est directement intégrée dans la requête SQL.

## 10.3 Protection avec les requêtes préparées

Avec PDO :

```php
$stmt = $pdo->prepare(
    "SELECT * FROM users WHERE email = :email"
);

$stmt->execute([
    'email' => $email
]);

$user = $stmt->fetch();
```

**Explication :**

- `prepare()` prépare la structure de la requête.
- `:email` représente un paramètre.
- `execute()` transmet la valeur du paramètre.
- La donnée est traitée comme une valeur et non comme du code SQL.

Les requêtes préparées sont une protection essentielle contre les injections SQL.

## 10.4 Protection contre les attaques XSS

Une autre menace est le XSS (Cross-Site Scripting).

Cette attaque consiste à injecter du contenu HTML ou JavaScript malveillant dans une page affichée à d'autres utilisateurs.

Pour afficher une donnée utilisateur de manière sécurisée :

```php
echo htmlspecialchars(
    $nom,
    ENT_QUOTES,
    'UTF-8'
);
```

Cette fonction transforme les caractères spéciaux en entités HTML afin d'éviter leur interprétation comme du code HTML.

# 11. students_count : cohérence des données

Dans la V1, le nombre d'inscrits était enregistré manuellement dans la colonne `enrolled` de la table `courses`.

Cette méthode crée une redondance : le nombre est stocké dans `courses`, alors que les inscriptions réelles sont représentées dans `enrollments`.

Dans la V2, la table `enrollments` constitue la source de référence pour connaître le nombre réel d'inscriptions.

Exemple :

```sql
SELECT
    c.id,
    c.titre,
    c.enrolled AS ancienne_valeur,
    COUNT(e.id) AS vrai_nombre_inscriptions
FROM courses c
LEFT JOIN enrollments e
    ON c.id = e.course_id
GROUP BY
    c.id,
    c.titre,
    c.enrolled;
```

Cette requête compare l'ancienne valeur avec le nombre réel d'inscriptions.

**Conclusion :** les deux valeurs peuvent être différentes parce que l'ancienne colonne était remplie manuellement et n'était pas synchronisée automatiquement avec les nouvelles inscriptions.

Pour afficher le nombre réel, il faut le calculer depuis `enrollments`.

# 12. Docker Compose

## 12.1 Définition

Docker Compose est un outil qui permet de définir et de démarrer plusieurs services d'une application à partir d'un fichier `docker-compose.yml`.

Dans SkillNest V2, deux services principaux sont utilisés :

| Service | Technologie | Rôle |
|---|---|---|
| web | Apache + PHP 8.3 | Exécuter l'application |
| db | MySQL 8.4 | Stocker les données |

## 12.2 Commandes principales

Démarrer les services :

```bash
docker compose up -d
```

Construire et démarrer :

```bash
docker compose up -d --build
```

Vérifier les services :

```bash
docker compose ps
```

Consulter les logs :

```bash
docker compose logs db
```

Arrêter les services :

```bash
docker compose stop
```

**Attention :** `docker compose down -v` supprime également le volume contenant les données de la base de données.

# 13. Conclusion générale

Le Sprint IV permet de comprendre les différentes étapes de développement d'une application web connectée à une base de données relationnelle.

Les principaux acquis sont :

- Concevoir un système avec des diagrammes UML et ERD.
- Identifier les relations entre les tables.
- Utiliser les jointures SQL pour récupérer des données.
- Organiser une base de données avec la normalisation.
- Connecter PHP à MySQL avec PDO.
- Traiter et valider les formulaires.
- Comprendre le fonctionnement des sessions.
- Protéger les mots de passe avec le hashage.
- Réduire les risques d'injection SQL et de XSS.
- Lancer plusieurs services avec Docker Compose.

Ces notions constituent une base importante pour développer des applications web structurées, maintenables et plus sécurisées.

---

# 14. Ressources complémentaires

- Documentation officielle PHP : https://www.php.net/manual/fr/
- Documentation PDO : https://www.php.net/manual/fr/book.pdo.php
- Documentation MySQL : https://dev.mysql.com/doc/
- Documentation Docker Compose : https://docs.docker.com/compose/