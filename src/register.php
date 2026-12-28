

<?php
require_once __DIR__ . '/config/database.php';

$erreurs = [];

if ($_SERVER['REQUEST_METHOD'] === 'POST') {

    $nom = trim($_POST['nom'] ?? '');
    $email = trim($_POST['email'] ?? '');
    $mdp = $_POST['mdp'] ?? '';
var_dump($erreurs);
exit;
    // Vérifier le nom
    if ($nom === '') {
        $erreurs[] = 'Le nom est obligatoire.';
    }

    // Vérifier l'email
    if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
        $erreurs[] = "L'email n'est pas valide.";
    }

    // Vérifier le mot de passe
    if (strlen($mdp) < 8) {
        $erreurs[] = '8 caractères minimum.';
    }

}
?>



<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Inscription | SkillNest</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>

<header>
    <div class="container">
        <div class="logo">SkillNest</div>
        <a href="index.php">Catalogue</a>
    </div>
</header>

<main class="container">
    <h1 class="section-title">Créer un compte</h1>

    <form method="POST" action="register.php">

        <div>
            <label for="nom">Nom</label>
            <input type="text" id="nom" name="nom">
        </div>

        <div>
            <label for="email">Email</label>
            <input type="email" id="email" name="email">
        </div>

        <div>
            <label for="mdp">Mot de passe</label>
            <input type="password" id="mdp" name="mdp">
        </div>

        <button type="submit" class="btn">S'inscrire</button>

    </form>
</main>

</body>
</html>
