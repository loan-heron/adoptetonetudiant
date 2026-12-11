<?php

require_once __DIR__ . '/Database.php';
require_once __DIR__ . '/Etudiant.php';

$pdo = Database::getInstance()->getConnexion();

$query = $pdo->query("SELECT * FROM etudiants");

$etudiants = $query->fetchAll(PDO::FETCH_ASSOC);

$etudiantsObjets = [];
foreach ($etudiants as $row) {
    $etudiantsObjets[] = hydrateEtudiants($row);
}




function hydrateEtudiants(array $row): Etudiant
{
    $etudiant = new Etudiant();
    $etudiant->setId((int) $row['id']);
    $etudiant->setPrenom($row['prenom']);
    $etudiant->setNom($row['nom']);
    $etudiant->setAge((int) $row['age']);
    $etudiant->setVille($row['ville']);
    $etudiant->setFormation($row['formation']);
    $etudiant->setNiveau($row['niveau']);
    $etudiant->setSpecialite($row['specialite']);
    $etudiant->setRecherche($row['recherche']);
    $etudiant->setDescription($row['description']);
    $etudiant->setPhoto($row['photo']);
    $etudiant->setDisponible((bool) $row['disponible']);

    return $etudiant;
}

echo "<table border='1' cellpadding='5'>";
echo "<tr><th>Id</th><th>Prenom</th><th>Nom</th><th>Age</th><th>Ville</th><th>Formation</th><th>Niveau</th><th>Specialite</th><th>Recherche</th><th>Description</th><th>Photo</th><th>Disponible</th></tr>";
foreach ($etudiantsObjets as $etudiant) {
    echo "<tr>";
    echo "<td>" . $etudiant->getId() . "</td>";
    echo "<td>" . $etudiant->getPrenom() . "</td>";
    echo "<td>" . $etudiant->getNom() . "</td>";
    echo "<td>" . $etudiant->getAge() . "</td>";
    echo "<td>" . $etudiant->getVille() . "</td>";
    echo "<td>" . $etudiant->getFormation() . "</td>";
    echo "<td>" . $etudiant->getNiveau() . "</td>";
    echo "<td>" . $etudiant->getSpecialite() . "</td>";
    echo "<td>" . $etudiant->getRecherche() . "</td>";
    echo "<td>" . $etudiant->getDescription() . "</td>";
    echo "<td>" . $etudiant->getPhoto() . "</td>";
    echo "<td>" . ($etudiant->isDisponible() ? 'oui' : 'non') . "</td>";
    echo "</tr>";
}
echo "</table>";