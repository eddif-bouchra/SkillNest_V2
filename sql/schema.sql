SET NAMES utf8mb4;
DROP DATABASE IF EXISTS skillnest;
CREATE DATABASE skillnest 
CHARACTER  SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE skillnest;

CREATE TABLE categories (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nom VARCHAR(40) NOT NULL UNIQUE,
    description TEXT,
    created_at DATE NOT NULL DEFAULT (CURRENT_DATE)
);
CREATE TABLE courses(
    id INT AUTO_INCREMENT  PRIMARY KEY,
    titre VARCHAR(60) NOT NULL,
    description TEXT NULL,
    formateur VARCHAR(100) NOT NULL,
    niveau ENUM('debutant', 'intermediaire', 'avance') NOT NULL,
    langue ENUM('fr', 'ar', 'en') NOT NULL DEFAULT('fr'),
    duree INT NOT NULL,
    CONSTRAINT chk_courses_duree CHECK (duree > 0),
    prix DECIMAL(8,2) NOT NULL DEFAULT (0),
    CONSTRAINT chk_courses_prix CHECK(prix >=0),
    rating DECIMAL(2,1),
    CONSTRAINT chk_courses_rating CHECK (rating IS NULL OR rating BETWEEN 0 AND 5),
    enrolled INT NOT NULL DEFAULT 0 ,
    CONSTRAINT chk_courses_enrolled CHECK (enrolled >= 0),
    status ENUM('brouillon','publie') NOT NULL DEFAULT('brouillon'),
    publication_date DATE NULL,
    category_id INT NOT NULL,
    CONSTRAINT fk_courses_category
    FOREIGN KEY (category_id)
    REFERENCES categories(id)
    ON DELETE RESTRICT
    ON UPDATE CASCADE
       
);
CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL,
    mot_de_passe VARCHAR(255) NOT NULL,
    role ENUM('apprenant', 'admin') NOT NULL DEFAULT 'apprenant',
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT uq_users_email UNIQUE (email)
);

CREATE TABLE lessons (
    id INT AUTO_INCREMENT PRIMARY KEY,
    course_id INT NOT NULL,
    title VARCHAR(150) NOT NULL,
    position INT NOT NULL,
    duration_minutes INT NOT NULL,

    CONSTRAINT chk_lessons_position
    CHECK (position > 0),

    CONSTRAINT chk_lessons_duration
    CHECK (duration_minutes > 0),

    CONSTRAINT uq_lessons_course_position
    UNIQUE (course_id, position),

    CONSTRAINT fk_lessons_course
    FOREIGN KEY (course_id)
    REFERENCES courses(id)
    ON DELETE CASCADE
    ON UPDATE CASCADE
);


CREATE TABLE enrollments (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    course_id INT NOT NULL,
    enrolled_at DATE NOT NULL DEFAULT (CURDATE()),
    progress INT NOT NULL DEFAULT 0,

    CONSTRAINT chk_enrollments_progress
    CHECK (progress BETWEEN 0 AND 100),

    CONSTRAINT uq_enrollments_user_course
    UNIQUE (user_id, course_id),

    CONSTRAINT fk_enrollments_user
    FOREIGN KEY (user_id)
    REFERENCES users(id)
    ON DELETE CASCADE,

    CONSTRAINT fk_enrollments_course
    FOREIGN KEY (course_id)
    REFERENCES courses(id)
    ON DELETE RESTRICT
);