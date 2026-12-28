
<?php

require_once __DIR__ . '/config/database.php';

// Vérifier l'identifiant du cours
$id = filter_input(INPUT_GET, 'id', FILTER_VALIDATE_INT);

if ($id === false || $id === null || $id <= 0) {
    exit('Cours introuvable');
}

// Récupérer le cours publié
$stmt = $pdo->prepare("
    SELECT
        c.id,
        c.titre,
        c.description,
        c.formateur,
        c.prix,
        c.niveau,
        c.langue,
        c.duree,
        cat.nom AS categorie
    FROM courses c
    INNER JOIN categories cat
        ON c.category_id = cat.id
    WHERE c.id = :id
    AND c.status = 'publie'
");

$stmt->execute(['id' => $id]);

$course = $stmt->fetch();

// Vérifier si le cours existe
if (!$course) {
    exit('Cours introuvable');
}

// Récupérer les leçons
$stmt = $pdo->prepare("
    SELECT title, position, duration_minutes
    FROM lessons
    WHERE course_id = :id
    ORDER BY position
");

$stmt->execute(['id' => $id]);

$lessons = $stmt->fetchAll();

?>

<!DOCTYPE html>
<html lang="fr">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>
        <?= htmlspecialchars($course['titre'], ENT_QUOTES, 'UTF-8') ?> | SkillNest
    </title>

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

    <a href="index.php" class="btn">← Retour au catalogue</a>

    <!-- Informations du cours -->
    <section class="course-details">

        <h1>
            <?= htmlspecialchars($course['titre'], ENT_QUOTES, 'UTF-8') ?>
        </h1>

        <p>
            <?= htmlspecialchars($course['description'] ?? '', ENT_QUOTES, 'UTF-8') ?>
        </p>

        <p>
            <strong>Formateur :</strong>
            <?= htmlspecialchars($course['formateur'], ENT_QUOTES, 'UTF-8') ?>
        </p>

        <p>
            <strong>Catégorie :</strong>
            <?= htmlspecialchars($course['categorie'], ENT_QUOTES, 'UTF-8') ?>
        </p>

        <p>
            <strong>Niveau :</strong>
            <?= htmlspecialchars($course['niveau'], ENT_QUOTES, 'UTF-8') ?>
        </p>

        <p>
            <strong>Langue :</strong>
            <?= htmlspecialchars($course['langue'], ENT_QUOTES, 'UTF-8') ?>
        </p>

        <p>
            <strong>Durée :</strong>
            <?= (int) $course['duree'] ?>
        </p>

        <p class="course-price">
            <?= htmlspecialchars((string) $course['prix'], ENT_QUOTES, 'UTF-8') ?> DH
        </p>

    </section>

    <!-- Leçons -->
    <h2 class="section-title">Programme du cours</h2>

    <?php if (empty($lessons)): ?>

        <div class="empty-message">
            Aucune leçon disponible pour ce cours.
        </div>

    <?php else: ?>

        <div class="lessons-list">

            <?php foreach ($lessons as $lesson): ?>

                <article class="lesson">

                    <h3>
                        <?= (int) $lesson['position'] ?>.
                        <?= htmlspecialchars($lesson['title'], ENT_QUOTES, 'UTF-8') ?>
                    </h3>

                    <span>
                        <?= (int) $lesson['duration_minutes'] ?> minutes
                    </span>

                </article>

            <?php endforeach; ?>

        </div>

    <?php endif; ?>

</main>

<footer>
    <p>© 2026 SkillNest - Tous droits réservés.</p>
</footer>

</body>
</html>
