SET NAMES utf8mb4;

CREATE DATABASE IF NOT EXISTS adopte_un_etudiant;
USE adopte_un_etudiant;

DROP TABLE IF EXISTS favoris;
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
    date_naissance DATE NOT NULL,
    ville VARCHAR(100) NOT NULL,
    formation VARCHAR(100) NOT NULL,
    niveau INT NOT NULL,
    specialite VARCHAR(50) NOT NULL,
    recherche VARCHAR(20) NOT NULL,
    description TEXT NOT NULL,
    photo VARCHAR(255) DEFAULT NULL,
    disponible TINYINT(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE competences (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(50) NOT NULL,
    etudiant_id INT NOT NULL,
    FOREIGN KEY (etudiant_id) REFERENCES etudiants(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE favoris (
    id INT AUTO_INCREMENT PRIMARY KEY,
    utilisateur_id INT NOT NULL,
    etudiant_id INT NOT NULL,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (utilisateur_id) REFERENCES utilisateurs(id) ON DELETE CASCADE,
    FOREIGN KEY (etudiant_id) REFERENCES etudiants(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO utilisateurs (nom, email, mot_de_passe) VALUES
('Studio Pixel', 'contact@studiopixel.test', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi'),
('Agence Nova', 'rh@agencenova.test', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi');

INSERT INTO etudiants (prenom, nom, date_naissance, ville, formation, niveau, specialite, recherche, description, photo) VALUES
('Lucas', 'Martin', '2006-03-14', 'Lyon', 'Bachelor Développement Web', 2, 'Développement', 'Alternance', 'Passionné de back-end, j''aime les projets PHP bien structurés.', 'lucas.jpg'),
('Emma', 'Bernard', '2007-06-02', 'Paris', 'Bachelor Design Graphique', 1, 'Design', 'Stage', 'Je crée des identités visuelles et des maquettes Figma soignées.', 'emma.jpg'),
('Nathan', 'Petit', '2004-09-21', 'Bordeaux', 'Mastère Data', 4, 'Data', 'Alternance', 'Je transforme les données en tableaux de bord utiles.', 'nathan.jpg'),
('Chloé', 'Robert', '2005-01-30', 'Lille', 'Bachelor Marketing Digital', 3, 'Marketing', 'Stage', 'Réseaux sociaux, SEO et création de contenu sont mon terrain de jeu.', 'chloe.jpg'),
('Hugo', 'Richard', '2006-07-11', 'Nantes', 'Bachelor Développement Web', 2, 'Développement', 'Stage', 'Front-end et animations CSS, je soigne chaque pixel.', 'hugo.jpg'),
('Léa', 'Durand', '2003-11-05', 'Marseille', 'Mastère Direction Artistique', 5, 'Design', 'CDI', 'Directrice artistique en devenir, je pilote des projets de A à Z.', 'lea.jpg'),
('Tom', 'Dubois', '2007-04-18', 'Toulouse', 'Bachelor Audiovisuel', 1, '3D / Vidéo', 'Stage', 'Montage, motion design et un peu de 3D sous Blender.', 'tom.jpg'),
('Inès', 'Moreau', '2004-02-27', 'Lyon', 'Mastère Cybersécurité', 4, 'Développement', 'Alternance', 'Je sécurise les applis web et j''adore les CTF.', 'ines.jpg'),
('Louis', 'Laurent', '2005-08-09', 'Rennes', 'Bachelor Jeu Vidéo', 3, '3D / Vidéo', 'Alternance', 'Game designer et modélisateur 3D, fan de jeux indés.', 'louis.jpg'),
('Jade', 'Simon', '2006-10-23', 'Paris', 'Bachelor Marketing Digital', 2, 'Marketing', 'Alternance', 'Community manager créative, toujours à l''affût des tendances.', 'jade.jpg');

INSERT INTO competences (nom, etudiant_id) VALUES
('PHP', 1), ('SQL', 1), ('HTML / CSS', 1),
('Figma', 2), ('Photoshop', 2), ('Illustrator', 2),
('Python', 3), ('SQL', 3),
('SEO', 4), ('Réseaux sociaux', 4),
('JavaScript', 5), ('HTML / CSS', 5), ('Figma', 5),
('Figma', 6), ('Illustrator', 6), ('Photoshop', 6),
('Premiere Pro', 7), ('Blender', 7),
('Python', 8), ('PHP', 8), ('SQL', 8),
('Blender', 9), ('JavaScript', 9),
('Réseaux sociaux', 10), ('Photoshop', 10);

INSERT INTO favoris (utilisateur_id, etudiant_id) VALUES
(1, 1), (1, 5), (2, 2), (2, 6);
