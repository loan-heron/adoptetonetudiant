SET NAMES utf8mb4;

CREATE DATABASE IF NOT EXISTS adopte_un_etudiant;
USE adopte_un_etudiant;

DROP TABLE IF EXISTS favoris;
DROP TABLE IF EXISTS etudiant_competence;
DROP TABLE IF EXISTS competences;
DROP TABLE IF EXISTS etudiants;
DROP TABLE IF EXISTS utilisateurs;

CREATE TABLE utilisateurs (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    mot_de_passe VARCHAR(255) NOT NULL,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE etudiants (
    id INT AUTO_INCREMENT PRIMARY KEY,
    prenom VARCHAR(50) NOT NULL,
    nom VARCHAR(50) NOT NULL,
    age INT NOT NULL,
    ville VARCHAR(100) NOT NULL,
    formation VARCHAR(100) NOT NULL,
    niveau VARCHAR(20) NOT NULL,
    specialite VARCHAR(50) NOT NULL,
    recherche VARCHAR(20) NOT NULL,
    description TEXT NOT NULL,
    photo VARCHAR(255) DEFAULT NULL,
    disponible TINYINT(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE competences (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(50) NOT NULL UNIQUE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE etudiant_competence (
    etudiant_id INT NOT NULL,
    competence_id INT NOT NULL,
    PRIMARY KEY (etudiant_id, competence_id),
    FOREIGN KEY (etudiant_id) REFERENCES etudiants(id) ON DELETE CASCADE,
    FOREIGN KEY (competence_id) REFERENCES competences(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE favoris (
    utilisateur_id INT NOT NULL,
    etudiant_id INT NOT NULL,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (utilisateur_id, etudiant_id),
    FOREIGN KEY (utilisateur_id) REFERENCES utilisateurs(id) ON DELETE CASCADE,
    FOREIGN KEY (etudiant_id) REFERENCES etudiants(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO utilisateurs (nom, email, mot_de_passe) VALUES
('Studio Pixel', 'contact@studiopixel.test', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi'),
('Agence Nova', 'rh@agencenova.test', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi');

INSERT INTO etudiants (prenom, nom, age, ville, formation, niveau, specialite, recherche, description, photo) VALUES
('Lucas', 'Martin', 20, 'Lyon', 'Bachelor Développement Web', 'Bac+2', 'Développement', 'Alternance', 'Passionné de back-end, j''aime les projets PHP bien structurés.', 'lucas.jpg'),
('Emma', 'Bernard', 19, 'Paris', 'Bachelor Design Graphique', 'Bac+1', 'Design', 'Stage', 'Je crée des identités visuelles et des maquettes Figma soignées.', 'emma.jpg'),
('Nathan', 'Petit', 22, 'Bordeaux', 'Mastère Data', 'Bac+4', 'Data', 'Alternance', 'Je transforme les données en tableaux de bord utiles.', 'nathan.jpg'),
('Chloé', 'Robert', 21, 'Lille', 'Bachelor Marketing Digital', 'Bac+3', 'Marketing', 'Stage', 'Réseaux sociaux, SEO et création de contenu sont mon terrain de jeu.', 'chloe.jpg'),
('Hugo', 'Richard', 20, 'Nantes', 'Bachelor Développement Web', 'Bac+2', 'Développement', 'Stage', 'Front-end et animations CSS, je soigne chaque pixel.', 'hugo.jpg'),
('Léa', 'Durand', 23, 'Marseille', 'Mastère Direction Artistique', 'Bac+5', 'Design', 'CDI', 'Directrice artistique en devenir, je pilote des projets de A à Z.', 'lea.jpg'),
('Tom', 'Dubois', 19, 'Toulouse', 'Bachelor Audiovisuel', 'Bac+1', '3D / Vidéo', 'Stage', 'Montage, motion design et un peu de 3D sous Blender.', 'tom.jpg'),
('Inès', 'Moreau', 22, 'Lyon', 'Mastère Cybersécurité', 'Bac+4', 'Développement', 'Alternance', 'Je sécurise les applis web et j''adore les CTF.', 'ines.jpg'),
('Louis', 'Laurent', 21, 'Rennes', 'Bachelor Jeu Vidéo', 'Bac+3', '3D / Vidéo', 'Alternance', 'Game designer et modélisateur 3D, fan de jeux indés.', 'louis.jpg'),
('Jade', 'Simon', 20, 'Paris', 'Bachelor Marketing Digital', 'Bac+2', 'Marketing', 'Alternance', 'Community manager créative, toujours à l''affût des tendances.', 'jade.jpg');

INSERT INTO competences (nom) VALUES
('PHP'), ('JavaScript'), ('HTML / CSS'), ('SQL'), ('Python'),
('Figma'), ('Photoshop'), ('Illustrator'), ('Blender'), ('Premiere Pro'),
('SEO'), ('Réseaux sociaux');

INSERT INTO etudiant_competence (etudiant_id, competence_id) VALUES
(1, 1), (1, 4), (1, 3),
(2, 6), (2, 7), (2, 8),
(3, 5), (3, 4),
(4, 11), (4, 12),
(5, 2), (5, 3), (5, 6),
(6, 6), (6, 8), (6, 7),
(7, 10), (7, 9),
(8, 5), (8, 1), (8, 4),
(9, 9), (9, 2),
(10, 12), (10, 7);

INSERT INTO favoris (utilisateur_id, etudiant_id) VALUES
(1, 1), (1, 5), (2, 2), (2, 6);
