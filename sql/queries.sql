USE skillnest;
--Afficher tout le catalogue
SELECT * FROM courses;


--Afficher uniquement le titre, le formateur et le prix

SELECT titre,formateur,prix
FROM courses;

--Afficher les cours publiés et gratuits
SELECT * FROM courses 
where status = 'publie' AND prix = 0;

 --Afficher les cours débutants en français
SELECT * FROM courses
WHERE niveau = 'debutant' AND langue = 'fr';

-- Afficher les cours entre 100 et 300 DH
SELECT * FROM courses
WHERE prix BETWEEN 100 AND 300;

--- Rechercher les cours contenant JavaScript
SELECT * FROM courses
WHERE titre LIKE '%JavaScript%' ;

--- Afficher les cours en arabe ou en anglais
SELECT * FROM courses
WHERE langue in ('ar','en');


-- Trier les cours du plus récent au plus ancien
SELECT * FROM courses
ORDER BY publication_date DESC;

-- Top 5 des cours les mieux notés
SELECT * FROM courses
ORDER BY rating DESC
LIMIT 5;



-- liste des formateurs sans doublon et les cours sans note,
SELECT DISTINCT formateur, rating
FROM courses
WHERE rating IS NULL;



--nombre des cours publies
SELECT COUNT(*) AS nbre_cours_publies
from courses
where status = 'publie';





--moyen de prix des cours payants
SELECT ROUND(AVG(PRIX), 2) AS prix_moyen
FROM courses
where prix >0;


--prix maximaux
SELECT MAX(prix) as prix_max
from courses
where prix > 0;


--prix minimal
SELECT MIN(prix)as prix_min
from courses
where prix > 0;


--la somme de prix 
SELECT SUM(prix * enrolled) AS chifre_affaire
FROM courses
where status = 'publie';




-- Total des inscrits
SELECT SUM(enrolled) AS total_inscrits
FROM courses
WHERE status = 'publie';



--nbre de coure par niveau
SELECT niveau, COUNT(*) AS nbre_cours
FROM courses
GROUP BY niveau;


-- inscrits par formateur du plus au moins suivi,
SELECT formateur, SUM(enrolled) AS total_inscrits
FROM courses
GROUP BY formateur
ORDER BY total_inscrits DESC;



-- formateurs ayant publié au moins 3 cours
SELECT formateur , COUNT(*) AS nbre_cours
FROM courses
WHERE status = 'publie'
GROUP BY formateur
HAVING COUNT(*) >= 3;






--INNER JOIN





SELECT c.titre, c.formateur, c.prix, cat.nom
FROM courses c
INNER JOIN categories cat
ON c.category_id = cat.id
WHERE c.status = 'publie'
ORDER BY c.titre;




--  Afficher les leçons d'un cours dans l'ordre

SELECT title, position, duration_minutes
FROM lessons
WHERE course_id = 1
ORDER BY position;


-- Afficher les cours d'un apprenant avec sa progression

SELECT u.nom, c.titre, e.progress
FROM enrollments e
INNER JOIN users u ON e.user_id = u.id
INNER JOIN courses c ON e.course_id = c.id;



--  Afficher les cours d'un apprenant par email

SELECT u.nom, c.titre, e.progress
FROM enrollments e
INNER JOIN users u ON e.user_id = u.id
INNER JOIN courses c ON e.course_id = c.id
WHERE u.email = 'mehdi@skillnest.com';

-- Afficher les apprenants d'un cours par titre
SELECT u.nom, u.email, c.titre, e.progress
FROM enrollments e
INNER JOIN users u ON e.user_id = u.id
INNER JOIN courses c ON e.course_id = c.id
WHERE c.titre = 'HTML';






-- LEFT JOIN, GROUP BY et HAVING



-- Nombre d'inscrits par cours (0 compris)

SELECT c.id, c.titre, COUNT(e.id) AS nb_inscrits
FROM courses c
LEFT JOIN enrollments e ON c.id = e.course_id
GROUP BY c.id, c.titre
ORDER BY nb_inscrits DESC;


-- Durée totale des leçons de chaque cours

SELECT c.id, c.titre,
       COALESCE(SUM(l.duration_minutes), 0) AS duree_totale
FROM courses c
LEFT JOIN lessons l ON c.id = l.course_id
GROUP BY c.id, c.titre
ORDER BY duree_totale DESC;


--  Apprenants inscrits à au moins 2 cours

SELECT u.id, u.nom, u.email, COUNT(e.id) AS nb_cours
FROM users u
INNER JOIN enrollments e ON u.id = e.user_id
WHERE u.role = 'apprenant'
GROUP BY u.id, u.nom, u.email
HAVING COUNT(e.id) >= 2
ORDER BY nb_cours DESC;










-- Comparer students_count avec les vraies inscriptions


SELECT
    c.id,
    c.titre,
    c.enrolled AS ancienne_valeur,
    COUNT(e.id) AS vrai_nombre_inscriptions
FROM courses c
LEFT JOIN enrollments e
    ON c.id = e.course_id
GROUP BY c.id, c.titre, c.enrolled
ORDER BY c.id;

