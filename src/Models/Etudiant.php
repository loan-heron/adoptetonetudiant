<?php

declare(strict_types=1);

class Etudiant
{
    private ?int $id = null;
    private string $prenom = '';
    private string $nom = '';
    private int $age = 0;
    private string $ville = '';
    private string $formation = '';
    private string $niveau = '';
    private string $specialite = '';
    private string $recherche = '';
    private string $description = '';
    private ?string $photo = null;
    private bool $disponible = false;

    public function __construct(?int $id = null, string $prenom = '', string $nom = '', int $age = 0, string $ville = '', string $formation = '', string $niveau = '', string $specialite = '', string $recherche = '', string $description = '', ?string $photo = null, bool $disponible = false)
    {
        $this->id = $id;
        $this->prenom = $prenom;
        $this->nom = $nom;
        $this->age = $age;
        $this->ville = $ville;
        $this->formation = $formation;
        $this->niveau = $niveau;
        $this->specialite = $specialite;
        $this->recherche = $recherche;
        $this->description = $description;
        $this->photo = $photo;
        $this->disponible = $disponible;
    }

    public function getId(): ?int
    {
        return $this->id;
    }

    public function setId(?int $id): void
    {
        $this->id = $id;
    }

    public function getPrenom(): string
    {
        return $this->prenom;
    }

    public function setPrenom(string $prenom): void
    {
        $this->prenom = $prenom;
    }

    public function getNom(): string
    {
        return $this->nom;
    }

    public function setNom(string $nom): void
    {
        $this->nom = $nom;
    }

    public function getAge(): int
    {
        return $this->age;
    }

    public function setAge(int $age): void
    {
        $this->age = $age;
    }

    public function getVille(): string
    {
        return $this->ville;
    }

    public function setVille(string $ville): void
    {
        $this->ville = $ville;
    }

    public function getFormation(): string
    {
        return $this->formation;
    }

    public function setFormation(string $formation): void
    {
        $this->formation = $formation;
    }

    public function getNiveau(): string
    {
        return $this->niveau;
    }

    public function setNiveau(string $niveau): void
    {
        $this->niveau = $niveau;
    }

    public function getSpecialite(): string
    {
        return $this->specialite;
    }

    public function setSpecialite(string $specialite): void
    {
        $this->specialite = $specialite;
    }

    public function getRecherche(): string
    {
        return $this->recherche;
    }

    public function setRecherche(string $recherche): void
    {
        $this->recherche = $recherche;
    }

    public function getDescription(): string
    {
        return $this->description;
    }

    public function setDescription(string $description): void
    {
        $this->description = $description;
    }

    public function getPhoto(): ?string
    {
        return $this->photo;
    }

    public function setPhoto(?string $photo): void
    {
        $this->photo = $photo;
    }

    public function isDisponible(): bool
    {
        return $this->disponible;
    }

    public function setDisponible(bool $disponible): void
    {
        $this->disponible = $disponible;
    }
}
