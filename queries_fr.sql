-- ============================================================
-- Campus Academy — questions d'entraînement
-- Chargez create.sql, puis insert.sql, puis répondez en SQL.
-- Écrivez votre requête sous chaque question. Commencez simple,
-- puis ajoutez le filtrage, le tri, les calculs, le regroupement
-- et les jointures.
-- ============================================================


-- ------------------------------------------------------------
-- PARTIE 1 — SELECT simple
-- Lire des lignes d'une table. Choisir des colonnes. Limiter le résultat.
-- ------------------------------------------------------------

-- 1. Affichez toutes les colonnes de tous les étudiants.
SELECT * FROM students;
-- 2. Affichez le nom et le bâtiment de chaque département.
SELECT name,building FROM departments;
-- 3. Affichez les 5 premiers étudiants (n'importe quelles 5 lignes suffisent pour l'instant).
SELECT * FROM students LIMIT 5;

-- ------------------------------------------------------------
-- PARTIE 2 — Filtrer avec WHERE
-- Garder uniquement les lignes qui respectent une condition.
-- ------------------------------------------------------------

-- 4. Listez les étudiants qui habitent à Madrid.
SELECT * FROM students WHERE city='Madrid';
-- 5. Listez les inscriptions avec une note de 8 ou plus.
SELECT * FROM enrollments WHERE grade >= 8;
-- 6. Listez les étudiants inscrits en 2024 qui habitent à Barcelone.
SELECT * FROM students GROUP BY city='Barcelona' HAVING enrollment_year='2024';

-- correcte 
SELECT * FROM students WHERE city='Barcelona' AND enrollment_year='2024';

-- ------------------------------------------------------------
-- PARTIE 3 — Trier avec ORDER B
-- Trier le résultat. ASC = croissant, DESC = décroissant.
-- ------------------------------------------------------------


-- 7. Listez les cours triés par crédits, du plus élevé au plus bas.
SELECT * FROM courses ORDER BY credits DESC;
-- 8. Listez les étudiants triés par ville, puis par nom de famille.
SELECT * FROM students ORDER BY city,last_name;
-- ------------------------------------------------------------
-- PARTIE 4 — Calculer
-- Construire de nouvelles valeurs à partir des colonnes existantes.
-- ------------------------------------------------------------

-- 9. Affichez le prénom, le nom et le salaire de chaque enseignant
--     après une augmentation de 10 %. Nommez la nouvelle colonne raised_salary.

SELECT first_name,last_name,salary * 0.1 AS raised_salary FROM teachers;

-- 10. Affichez le titre de chaque cours et ses crédits multipliés par 10
--     sous le nom credit_points.
SELECT title,credits * 10 AS credit_points FROM courses;

-- 11. Affichez chaque inscription notée et la note en pourcentage
--     sur 100. Nommez la colonne grade_percent.
--     Exemple : la note 8.50 devient 85.00
SELECT enrollment_id,student_id,course_id,grade * 10 AS grade_percent FROM enrollments WHERE grade IS NOT NULL;

-- ------------------------------------------------------------
-- PARTIE 5 — Regrouper et fonctions d'agrégation
-- COUNT, SUM, AVG, MIN, MAX. Utilisez GROUP BY. Filtrez les groupes avec HAVING.
-- ------------------------------------------------------------


-- 12. Combien d'étudiants habitent dans chaque ville ?
SELECT city,COUNT(student_id) AS STUDENT_COUNT FROM students GROUP BY city;
-- 13. Quel est le salaire moyen de tous les enseignants ?
SELECT ROUND(AVG(salary),2) FROM teachers;
-- 14. Quel est le salaire moyen dans chaque department_id ?
SELECT department_id,ROUND(AVG(salary),2) AS salary_moyen FROM teachers GROUP by department_id;
-- 15. Combien de cours chaque teacher_id enseigne-t-il ?
SELECT teacher_id,COUNT(*) AS course_count FROM courses GROUP BY teacher_id;
-- 16. Quelle est la note la plus haute, la plus basse et la moyenne
--     dans les inscriptions ? Ignorez les lignes où la note est NULL.
SELECT MAX(grade) AS NB_MAX,AVG(grade) AS NB_MOYEN,MIN(grade) AS NB_MIN FROM enrollments WHERE grade IS NOT NULL;
-- 17. Combien d'inscriptions chaque course_id a-t-il ?
SELECT course_id,COUNT(*) AS total_insc FROM enrollments GROUP BY course_id;
-- 18. Quelles villes ont plus de 3 étudiants ?
--     Indice : GROUP BY,  HAVING
SELECT city FROM students GROUP BY city HAVING COUNT(*) > 3;


-- ------------------------------------------------------------
-- PARTIE 6 — Joindre des tables
-- Combiner des lignes de deux tables ou plus grâce aux clés correspondantes.
-- Regardez erd.png si vous n'êtes pas sûr des colonnes à relier.
-- ------------------------------------------------------------

-- 19. Listez chaque enseignant avec le nom de son département.
--     Affichez first_name, last_name et le nom du département.
SELECT t.first_name,t.last_name,d.name
FROM teachers t
INNER JOIN departments d
ON department_id = department_id
-- 20. Listez chaque cours avec le nom de famille de l'enseignant qui le donne.
SELECT 
first_name
last_name
FROM teachers
LEFT JOIN courses
ON teacher_id = teacher_id;


-- 21. Listez chaque inscription avec le nom de famille de l'étudiant et le titre du cours.


-- 22. Listez le titre de chaque cours, le nom de famille de l'enseignant et le nom du département.

-- 23. Listez chaque étudiant et le nombre de cours auxquels il est inscrit. Incluez les étudiants avec zéro inscription.

-- 24. Quels étudiants n'ont aucune inscription ?

-- 25. Pour chaque ville, affichez la note moyenne des étudiants de cette ville.
