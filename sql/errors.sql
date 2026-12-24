
USE skillnest;

-- TEST 1 : Double inscription
INSERT INTO enrollments (user_id, course_id)
VALUES (2, 1);

--ERROR 1062 (23000): Duplicate entry '2-1' for key 'enrollments.uq_enrollments_user_course'
--La contrainte UNIQUE empêche un apprenant de s'inscrire deux fois au même cours.


-- TEST 2 : Progression supérieure à 100
UPDATE enrollments
SET progress = 120
WHERE user_id = 2 AND course_id = 1;

--ERROR 3819 (HY000): Check constraint 'chk_enrollments_progress' is violated.
--La contrainte CHECK impose une progression comprise entre 0 et 100.




-- TEST 3 : Supprimer un cours avec des inscrits
DELETE FROM courses
WHERE id = 1;

--ERROR 1451 (23000): Cannot delete or update a parent row: a foreign key constraint fails (`skillnest`.`enrollments`, CONSTRAINT `fk_enrollments_course` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`) ON DELETE RESTRICT)
--ON DELETE RESTRICT empêche la suppression d'un cours qui possède des inscriptions.
