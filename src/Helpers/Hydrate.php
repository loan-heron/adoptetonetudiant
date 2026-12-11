<?php

function hydrate(string $class, array $row): object
{
    $objet = new $class();

    foreach ($row as $colonne => $valeur) {
        $setter = 'set' . str_replace('_', '', ucwords($colonne, '_'));

        if (method_exists($objet, $setter)) {
            $objet->$setter($valeur);
        }
    }

    return $objet;
}
