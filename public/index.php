<?php
// public/index.php : point d'entrée unique du site
require __DIR__ . '/../vendor/autoload.php';
require __DIR__ . '/../app/helpers.php';

// Dossier des vues
Flight::set('flight.views.path', __DIR__ . '/../app/views');

// Connexion à la base SQLite (créée plus tard avec sql/schema.sql)
Flight::register('db', 'PDO', ['sqlite:' . __DIR__ . '/../data/shop.db'], function ($pdo) {
    $pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
    $pdo->setAttribute(PDO::ATTR_DEFAULT_FETCH_MODE, PDO::FETCH_ASSOC);
    $pdo->exec('PRAGMA foreign_keys = ON');
});

// Routes : une personne par fichier pour éviter les conflits Git
require __DIR__ . '/../app/routes/front.php';   // site public (personne A)
require __DIR__ . '/../app/routes/admin.php';   // backoffice (personne B)

Flight::start();
