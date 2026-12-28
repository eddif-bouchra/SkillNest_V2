
<?php

require_once __DIR__ . '/config/database.php';

// Récupérer les catégories
$stmt = $pdo->query("
    SELECT id, nom
    FROM categories
    ORDER BY nom
");

$categories = $stmt->fetchAll();

// Récupérer le filtre depuis l'URL
$categoryId = filter_input(
    INPUT_GET,
    'category_id',
    FILTER_VALIDATE_INT
);

// Requête des cours publiés
$sql = "
    SELECT
        c.id,
        c.titre,
        c.description,
        c.formateur,
        c.prix,
        c.niveau,
        cat.nom AS categorie
    FROM courses c
    INNER JOIN categories cat
        ON c.category_id = cat.id
    WHERE c.status = 'publie'
";

$params = [];

// Appliquer le filtre
if ($categoryId !== null && $categoryId !== false && $categoryId > 0) {
    $sql .= " AND c.category_id = :cat";
    $params['cat'] = $categoryId;
}

$sql .= " ORDER BY c.titre";

$stmt = $pdo->prepare($sql);
$stmt->execute($params);

$courses = $stmt->fetchAll();

?>

<!DOCTYPE html>
<html lang="fr">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>SkillNest | Catalogue</title>
    <link rel="stylesheet" href="style.css">
</head>

<body>

<header>
    <div class="container">
        <div class="logo">SkillNest</div>
        <a href="index.php">Accueil</a>
    </div>
</header>

<main class="container">

    <h1 class="section-title">Découvrez nos formations</h1>

    <p style="margin-bottom: 20px; color: #68756c;">
        Développez vos compétences avec nos cours en ligne.
    </p>

    <!-- Catégories -->
    <h2 class="section-title">Catégories</h2>

    <div class="categories">

        <a
            href="index.php"
            class="category-btn <?= ($categoryId === null) ? 'active' : '' ?>"
        >
            Toutes
        </a>

        <?php foreach ($categories as $categorie): ?>

            <a
                href="index.php?category_id=<?= (int) $categorie['id'] ?>"
                class="category-btn <?= ($categoryId === (int) $categorie['id']) ? 'active' : '' ?>"
            >
                <?= htmlspecialchars($categorie['nom'], ENT_QUOTES, 'UTF-8') ?>
            </a>

        <?php endforeach; ?>

    </div>

    <!-- Cours -->
    <h2 class="section-title">Nos cours</h2>

    <?php if (empty($courses)): ?>

        <div class="empty-message">
            Aucun cours trouvé dans cette catégorie.
        </div>

    <?php else: ?>

        <div class="courses-grid">

            <?php foreach ($courses as $course): ?>

                <article class="course-card">

                    <h3>
                        <?= htmlspecialchars($course['titre'], ENT_QUOTES, 'UTF-8') ?>
                    </h3>

                    <p>
                        <?= htmlspecialchars($course['description'] ?? '', ENT_QUOTES, 'UTF-8') ?>
                    </p>

                    <p>
                        Formateur :
                        <?= htmlspecialchars($course['formateur'], ENT_QUOTES, 'UTF-8') ?>
                    </p>

                    <p>
                        Catégorie :
                        <?= htmlspecialchars($course['categorie'], ENT_QUOTES, 'UTF-8') ?>
                    </p>

                    <p>
                        Niveau :
                        <?= htmlspecialchars($course['niveau'], ENT_QUOTES, 'UTF-8') ?>
                    </p>

                    <p class="course-price">
                        <?= htmlspecialchars((string) $course['prix'], ENT_QUOTES, 'UTF-8') ?> DH
                    </p>

                    <a
                        href="course.php?id=<?= (int) $course['id'] ?>"
                        class="btn"
                    >
                        Voir le cours
                    </a>

                </article>

            <?php endforeach; ?>

        </div>

    <?php endif; ?>

</main>

<footer>
    <p>© 2026 SkillNest - Apprendre aujourd'hui, réussir demain.</p>
</footer>

</body>
</html>
