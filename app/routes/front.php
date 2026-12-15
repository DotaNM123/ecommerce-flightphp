<?php
// app/routes/front.php : routes du site public (personne A)

Flight::route('/', function () {
    page('home', ['titre' => 'Accueil']);
});
