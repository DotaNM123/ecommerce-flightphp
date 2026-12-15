<?php
// app/helpers.php : fonctions communes

/**
 * Affiche une page complète : header + contenu + footer dans le layout.
 * Utilisation : page('home', ['titre' => 'Accueil']);
 */
function page($vue, $donnees = [])
{
    $donnees['titre'] = $donnees['titre'] ?? 'Boutique';

    // Chaque Flight::render avec un 3e paramètre range le HTML dans une variable
    Flight::render('partials/header', $donnees, 'header');
    Flight::render('partials/footer', $donnees, 'footer');
    Flight::render($vue, $donnees, 'contenu');

    // Le layout est appelé en dernier : il affiche $header, $contenu et $footer
    Flight::render('layout', $donnees);
}
